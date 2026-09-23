# CSE331 Operating Systems — Distributed Inference on xv6-RISC-V

Coursework repository for the CSE331 semester project at IBA, Karachi.
The system under study is a modified xv6-RISC-V kernel that performs
Llama-architecture transformer inference, with model weights fetched over UDP
and transformer layers sharded across a ring of worker nodes via ONC RPC.

Upstream system: https://github.com/afafirfan/Milestone-1-  (commit `dd166bf`)

## Team

| Member | ERP | Role |
|---|---|---|
| Sagar Lekhraj | 29325 | Group Leader |
| Omar Khan | 31599 | Member |
| Samee Mudassar | 30765 | Member |
| Ibrahim Fareed | 30241 | Member |

## Milestones

| Milestone | Title | Status |
|---|---|---|
| 1 | Understand and Characterise | complete |
| 2 | — | not started |

## Layout

```
milestone1/
├── milestone1_report.tex     # main report (pdflatex, run twice)
├── render_figures.sh         # mermaid sources -> PNG
├── figures_src/              # Mermaid sources F0–F7 (diffable)
├── figures/                  # rendered figures + iba_logo.png + statediagram.png
├── screenshots/              # terminal captures 1–39
└── evidence/                 # raw transcripts from every run
```

## Building the report

```bash
cd milestone1
./render_figures.sh          # needs: npm install -g @mermaid-js/mermaid-cli
pdflatex milestone1_report.tex
pdflatex milestone1_report.tex
```

Missing images render as a labelled placeholder, so the document compiles at any
stage of asset completion.

## Milestone 1 headline results

Fixed workload: `stories15M`, 32 steps, temperature 0, 1 CPU per node.

| Topology | Throughput | Ring RTT/token | compute | network |
|---|---|---|---|---|
| Single node (mean of 3 prompts) | 4.40 tok/s | — | — | — |
| 2 workers | 2.5 tok/s | 394,643 µs | 183,486 µs | 211,157 µs |
| 3 workers | 1.6 tok/s | 617,844 µs | 241,723 µs | 376,121 µs |

Instructions retired (mean of 3 prompts, `-icount shift=0`): **11,837,710,016**

Regression suites: kernel 14 passed · weightfetch 4 passed · distinf 2 passed, 6 skipped.

Key finding: adding workers **reduces** throughput. Per-hop transport cost
(XDR, RPC dispatch, IP reassembly of 3,100-byte hops) exceeds the per-shard
compute saved at this model size.

## Note on the `evidence/` directory

Transcripts are captured with `script(1)`. A transcript is only flushed to disk
when the recorded shell exits — a file that looks empty usually means the
recording session is still open. Check with `ps -ef | grep "[s]cript -q"`.
