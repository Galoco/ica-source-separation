# Blind audio source separation with ICA

Six audio recordings are mixed with a random 6 × 6 matrix and recovered again, without knowing the mixing matrix, using Independent Component Analysis (fixed-point / FastICA algorithm) in MATLAB.

![Original audios (top) and their ICA estimates (bottom)](docs/img/sources-and-estimates.png)

| | |
|---|---|
| **Date** | October 2022 |
| **Course** | Procesos Estocásticos (86.09), Universidad de Buenos Aires (FIUBA), 2nd semester 2022 |
| **Type** | Course project (group of 4) |
| **Authors** | Galileo Cofone Polack, Santiago López, Ignacio de Matías Pose ([GitHub](https://github.com/ignaciodematias)), Mariano Agustín de Vedia ([GitHub](https://github.com/deve023)) |

## Academic objective

Study and implement a fixed-point algorithm for Independent Component Analysis, in two parts:
1. Theory: the ICA model, the optimisation problem, the fixed-point iteration, and two ways to extract several components (deflation and symmetric decorrelation), with their convergence.
2. Practice: use the algorithm in MATLAB to separate six mixed audio signals.

## What was done

- **Sources:** six recordings, cut to 6 s each (264 600 samples at 44.1 kHz). They are the rows of the source matrix **S**.
- **Mixing:** a random 6 × 6 matrix **A** with uniform entries gives the observed mixtures **X = A S**.
- **Separation:** `fastica(X)`, with deflation and the Newton iteration (μ = 1) as defaults; whitening is done inside FastICA.
- **Check:** the sources, mixtures and estimates are plotted and played back. Every estimate could be matched by ear to one original (ICA recovers the sources up to order and scale). Repeating with 5 different random mixtures, and with other voice recordings, gave the same result.

![Original audios (top) and the random mixtures (bottom)](docs/img/sources-and-mixtures.png)

The derivation and the discussion are in the report: [docs/report-es.pdf](docs/report-es.pdf) (in Spanish).

## Running it

1. Download the FastICA package (Hyvärinen et al., Aalto University): <https://research.ics.aalto.fi/ica/fastica/> and add it to the MATLAB path.
2. Put six `.wav` files of at least 6 s at 44.1 kHz next to the script and edit the `files` list. The original recordings are not included in this repository.
3. Run [`src/ica_audio_separation.m`](src/ica_audio_separation.m).

## Private materials

Some material stays in a private companion repository (`ica-source-separation-private`):

```
ica-source-separation-private/
├── borrador-oct-2022/      earlier draft of the script (shorter clips, 10 000 samples)
├── audios-borrador/        music stems used by the draft (third-party sample pack)
└── fastica-copia-local/    local copy of FastICA 2.1 (third-party)
```

The draft script can be requested by email: **gcofone@fi.uba.ar**. The stems and FastICA are third-party material and are not shared; FastICA can be downloaded from the link above.

## References

- A. Hyvärinen, *Fast and Robust Fixed-Point Algorithms for Independent Component Analysis*, IEEE Trans. Neural Networks, 10(3):626–634, 1999. [doi:10.1109/72.761722](https://doi.org/10.1109/72.761722)
- The FastICA MATLAB package, <https://research.ics.aalto.fi/ica/fastica/>.

## About this repository

Claude (Anthropic's AI assistant) may appear in this repository's contributor list because it was used in 2026 to organize the files and prepare them for GitHub. The project work itself was done by the authors listed above.
