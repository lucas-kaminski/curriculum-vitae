# Lucas Kaminski — CV

**[Download the latest PDF](https://github.com/lucas-kaminski/curriculum-vitae/releases/latest/download/Lucas_Kaminski_CV.pdf)**

<p>
  <img src="docs/preview-1.png" width="49%" alt="CV page 1">
  <img src="docs/preview-2.png" width="49%" alt="CV page 2">
</p>

## How it's built

The CV is a single HTML file, `cv.html`, printed to PDF by headless Chrome.
`build.sh` renders twice: the first pass counts pages, the second stretches the
body so the footer sits at the foot of the last page.

    ./build.sh              # -> dist/Lucas_Kaminski_CV.pdf
    ./build.sh cv-node.html # -> dist/Lucas_Kaminski_CV_node.pdf

Building `cv.html` also refreshes `docs/preview-*.png` and uploads the PDF to a
GitHub release tagged with the day. Needs Google Chrome, poppler-utils and `gh`.

A pre-commit hook in `.githooks` runs the build whenever `cv.html` is committed
(enable it once with `git config core.hooksPath .githooks`).

`refresh.sh` rebuilds and pushes when the month turns, since durations and
"Last updated" only change then. User units in `systemd/` run it daily at 12:00
and at shutdown; it does nothing until the month changes. Install once with
`systemctl --user link $PWD/systemd/cv-refresh.service` and
`systemctl --user enable --now $PWD/systemd/cv-refresh.timer $PWD/systemd/cv-refresh-shutdown.service`.

To tailor it for a role, copy `cv.html` and edit. Git history is the version log.
