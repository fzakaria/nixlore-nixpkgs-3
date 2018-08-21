From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 21 Aug 2018 16:39:17 +0000
Message-ID: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Get Texlive 2018 out before the end of 2018, and hopefully into 18.09. Close #40232.

Temporarily based on master for easier building and testing. Will  rebase on staging when ready.

###### Current status

- [x] All of `texlive.bin` builds locally on x64_64-linux
- [x] packages updated to snapshot as of 2018-08-22,
- [x] `texlive.combined.scheme-full` builds
- [x] `pdflatex`/`lualatex` tested with some beamer slides and documents, ok so far
- [ ] The entire toolchain needs a lot of testing - help appreciated! 
- [ ] We need a solution for hosting a stable snapshot of the package sources because official CTAN mirrors are a moving target, not under version control. Possibly IPFS, project-owned servers, ...


---

cc @bhipple @vcunat @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45432
base-commit: 4c2d822fad93901b18a7ddcc1c9c17f9311c1413
