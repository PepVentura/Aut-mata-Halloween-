"""
"Polska del gnomo" — melodía original para el autómata (temporada de Navidad).
Polska nórdica en 3/4, modo re dórico, 144 ppm, 16 compases = 20 s.
Caja de música (melodía) + punteo tipo kantele (Karplus-Strong) + cascabeles.
Pensada para un altavoz pequeño: todo por encima de ~250 Hz.
"""
import numpy as np
from scipy.io import wavfile
from scipy.signal import butter, sosfilt

SR = 44100
BPM = 144
BEAT = 60 / BPM            # 0,4167 s
BAR = 3 * BEAT             # 1,25 s
DUR = 16 * BAR             # 20 s
rng = np.random.default_rng(1225)

def f(n):  # nota MIDI -> Hz
    return 440.0 * 2 ** ((n - 69) / 12)

N = dict(A4=69, B4=71, C5=72, D5=74, E5=76, F5=77, G5=79, A5=81, B5=83, C6=84, D6=86,
         D4=62, E4=64, F4=65, G4=67, C4=60, A3=57)

# ---------- Melodía (nota, pulsos) ----------
mel = [
    # A
    ("D5", .75), ("E5", .25), ("F5", 1), ("A5", 1),
    ("G5", .5), ("F5", .5), ("E5", 1), ("C5", 1),
    ("D5", .75), ("E5", .25), ("F5", 1), ("A5", .5), ("B5", .5),
    ("C6", 1), ("B5", .5), ("A5", .5), ("A5", 1),
    ("D6", .75), ("C6", .25), ("A5", 1), ("F5", 1),
    ("G5", .5), ("A5", .5), ("B5", 1), ("G5", 1),
    ("A5", .75), ("G5", .25), ("F5", .5), ("E5", .5), ("C5", 1),
    ("D5", 2), ("A4", 1),
    # B
    ("F5", .5), ("A5", .5), ("C6", 1), ("A5", 1),
    ("B5", .5), ("C6", .5), ("D6", 1), ("B5", 1),
    ("A5", .5), ("G5", .5), ("F5", 1), ("E5", .5), ("F5", .5),
    ("G5", 1.5), ("A5", .5), ("E5", 1),
    ("F5", .5), ("A5", .5), ("D6", 1), ("C6", .75), ("A5", .25),
    ("G5", .5), ("E5", .5), ("C5", 1), ("E5", 1),
    ("D5", .75), ("E5", .25), ("F5", .5), ("E5", .5), ("C5", 1),
    ("D5", 3),
]
assert abs(sum(d for _, d in mel) - 48) < 1e-9, sum(d for _, d in mel)

# ---------- Acordes por compás (raíz, terceras/quintas) ----------
acordes = ["Dm", "C", "Dm", "Am", "Dm", "G", "C", "Dm",
           "F", "G", "Dm", "C", "Dm", "C", "Dm", "Dm"]
voces = {  # (bajo en la parte 1, notas de las partes 2 y 3)
    "Dm": ("D4", ["F4", "A4"]), "C": ("C4", ["E4", "G4"]), "Am": ("A3", ["C5", "E4"]),
    "G": ("G4", ["B4", "D5"]), "F": ("F4", ["A4", "C5"]),
}

def caja_musica(freq, dur):
    n = int(SR * max(dur, 0.9))
    t = np.arange(n) / SR
    s = np.zeros(n)
    for k, a in [(1, 1.0), (2, .32), (3, .11), (4.17, .05)]:
        s += a * np.sin(2 * np.pi * freq * k * t) * np.exp(-t * (2.2 + 1.6 * k))
    s *= np.minimum(1, t / 0.003)
    return s

def kantele(freq, dur, brillo=0.5):
    n = int(SR * dur)
    p = int(round(SR / freq))
    buf = rng.uniform(-1, 1, p)
    out = np.zeros(n)
    for i in range(n):
        out[i] = buf[i % p]
        j = (i + 1) % p
        buf[i % p] = 0.996 * (brillo * buf[i % p] + (1 - brillo) * buf[j])
    return out * np.minimum(1, np.arange(n) / (SR * 0.002))

def cascabel(fuerza=1.0):
    n = int(SR * 0.16)
    t = np.arange(n) / SR
    s = np.zeros(n)
    for _ in range(5):  # varios cascabelitos algo desfasados
        off = int(rng.uniform(0, 0.012) * SR)
        fr = rng.uniform(2600, 6200)
        e = np.exp(-t * rng.uniform(28, 45))
        g = np.sin(2 * np.pi * fr * t) * e + 0.5 * np.sin(2 * np.pi * fr * 1.47 * t) * e
        s[off:] += g[: n - off]
    return fuerza * s / 5

total = np.zeros(int(SR * (DUR + 1)))
def poner(señal, inicio, gan):
    i = int(inicio * SR)
    j = min(len(total), i + len(señal))
    total[i:j] += gan * señal[: j - i]

# Melodía
t = 0.0
for nota, d in mel:
    dur = d * BEAT
    poner(caja_musica(f(N[nota]), dur + 0.6), t, 1.0)
    # eco a la octava, muy suave, en las notas largas
    if d >= 1:
        poner(caja_musica(f(N[nota]) * 2, 0.6), t + 0.01, 0.18)
    t += dur

# Acompañamiento de polska: bajo en la 1, acorde en la 2 y la 3
for c, nombre in enumerate(acordes):
    b, sup = voces[nombre]
    t0 = c * BAR
    poner(kantele(f(N[b]), 1.1, 0.45), t0, 0.55)
    for p in (1, 2):
        for k, nn in enumerate(sup):
            poner(kantele(f(N[nn]), 0.7, 0.55), t0 + p * BEAT + k * 0.012, 0.28)

# Cascabeles: partes 2 y 3; en la segunda mitad, también corcheas
for c in range(16):
    t0 = c * BAR
    golpes = [1, 2] if c < 8 else [1, 1.5, 2, 2.5]
    if c == 15:
        golpes = [0]
    for g in golpes:
        poner(cascabel(1.0 if g in (1, 2) else 0.6), t0 + g * BEAT + rng.uniform(-0.006, 0.006), 0.22)

# Destello final
for k, nn in enumerate(["D5", "F5", "A5", "D6"]):
    poner(caja_musica(f(N[nn]), 1.0), 15 * BAR + BEAT + k * 0.07, 0.35)

# ---------- Mezcla para altavoz pequeño ----------
total = total[: int(SR * DUR)]
total = sosfilt(butter(2, 250, "highpass", fs=SR, output="sos"), total)
total = sosfilt(butter(2, 7500, "lowpass", fs=SR, output="sos"), total)
total /= np.max(np.abs(total))
total = np.tanh(1.6 * total) / np.tanh(1.6)       # algo más de volumen percibido
fade = int(SR * 0.4)
total[-fade:] *= np.linspace(1, 0, fade)
total *= 10 ** (-1 / 20)                           # pico a -1 dBFS

wavfile.write("polska_del_gnomo.wav", SR, (total * 32767).astype(np.int16))
print(f"duración {len(total)/SR:.2f} s, pico {np.max(np.abs(total)):.3f}, "
      f"RMS {20*np.log10(np.sqrt(np.mean(total**2))):.1f} dBFS")
