# NAVI paper: "Does Attention Track Severity?"

IEEE journal format. Each person writes their own files in `sections/`. All references are already in `references.bib`, so you only write text and `\cite{...}`.

## Who writes what

Open your file. The comments at the top tell you what to write, which numbers to use, where to check them, and which citation keys fit. Each `% >` line becomes one sentence.

| Person | Files in `sections/` |
|---|---|
| **Miaki** | `abstract`, `introduction`, `related_testing`, `methods_controls`, `methods_screen_causal`, `methods_explore`, `methods_ethics`, `results_attention`, `discussion_main`, `discussion_limitations`, `conclusion`, `ai_and_ack` |
| **Jovan** | `related_attention`, `methods_model`, `methods_layers`, `results_layers`, `discussion_arms` |
| **Stavey** | `methods_data`, `methods_folds`, `methods_stats`, `discussion_time` |
| **Andrew** | `related_sepsis`, `methods_outcome`, `methods_baselines`, `methods_performance`, `results_performance`, `results_transport`, `discussion_practical` |
| **Chaychin** | `availability` |

**Writing order:** Methods first, then Results, then Related Work and Discussion. Miaki writes the Introduction, Abstract and Conclusion last.

**Where the numbers come from:** the shared *Project Context* folder (`RESULTS_SUMMARY.md`, `01_FULL_RESULTS_REPORT.md`, `NAVI_run_log.xlsx`, and the v1 reference draft). Copy numbers exactly. If a number in your file's comments doesn't match the source, ask Miaki; don't guess.

**When your part is done:**
1. Delete the `% >` lines you covered and the red `\TODO{...}` line at the end of your file.
2. Build once and check your part looks right in the PDF.
3. Commit with a message like `methods_data: first draft` and push.

## Writing rules

- English, **one sentence per line** (fewer merge conflicts, clearer diffs).
- Cite like this: `...without changing predictions~\cite{jain2019attention}.` The `~` keeps the number on the same line. For several: `\cite{key1,key2}`.
- Use only keys from `references.bib` (list with descriptions: `CITATION_KEYS.md`). Need a new reference? Ask Miaki first.
- Fold names: `\fold{fit}`, `\fold{val}`, `\fold{loc}`, `\fold{conf-a}`, `\fold{conf-b}`, `\fold{ext}`.
- Percent sign: `\%`. Approx: `about 0.81`, not `~0.81`. Math: `$t{+}6$`, `$\lambda$`.
- Never write: "first", "state of the art", "clinically useful", "attention is meaningless", "no association", or "pre-registered" on its own (write "frozen in advance").
- Don't edit `main.tex` or other people's files. If something needs changing there, tell the owner.

## One-time setup

**WSL / Linux:** `sudo apt install texlive-latex-extra texlive-fonts-recommended texlive-science texlive-publishers latexmk`
(`texlive-publishers` provides the IEEEtran bibliography style.)

**Windows:**
Run in PowerShell, then restart your computer (so PATH updates):

    winget install -e --id MiKTeX.MiKTeX
    winget install -e --id StrawberryPerl.StrawberryPerl
    winget install -e --id Git.Git
    winget install -e --id Microsoft.VisualStudioCode

Then open **MiKTeX Console** → Settings → "Install missing packages on-the-fly" → **Always**,
and click **Check for updates** once.

Clone the repo, open the folder in VS Code, and install the recommended extensions when asked.

## Daily use
- Build: save any `.tex` file (or Ctrl+Alt+B). Output: `build/main.pdf`
- Preview: Ctrl+Alt+V
- Source -> PDF: Ctrl+Alt+J. PDF -> source: double-click in the PDF.
- Red `[TODO: ...]` marks in the PDF are parts still to write.

## Team rules
1. `git pull` before you start, commit + push when you stop.
2. Each person edits only their own files in `sections/`.
3. One sentence per line (fewer merge conflicts).
4. Never commit the PDF or `build/` (already in .gitignore).
5. New package? Ask Miaki to add it to `main.tex`.
6. Match file names exactly, including capitals: `\includegraphics{fig1}` for `fig1.png`, never `Fig1`.
   (Windows ignores case, Linux/WSL doesn't, so the build breaks on WSL only.)
7. Use forward slashes in paths: `\input{sections/methods_data}`, never `sections\methods_data`.
8. If the build works for one person but not another because of a missing package,
   WSL users install it with apt (search with `apt-file search <name>.sty`).
