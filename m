From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: investigate usage of `unittest`
Date: Sat, 08 Aug 2026 16:50:58 +0000
Message-ID: <550532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550532
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808165058.mao0j1f9xzDY2G5XBiG4jwq9zta_SeTi-ecGN_YtfTs@z>

A very small investigation case, for usage of `python -m unittest` and counterparts. They can probably be replaced with `unittestCheckHook`.

- [x] `python` - *not touching that!*
- [x] `paperwork` - *big complex `checkPhase`*
- [x] `python3Packages.gpxpy` #550539
- [x] `python3Packages.pytweening` #550548
- [ ] `python3Packages.tkinter` - *big complex `checkPhase`*
- [ ] `pkgs/by-name/fl/flatten-references-graph/helpers.nix` *i dont have a single clue what is this *
- [x] `python3Packages.htmlgen` #550586
- [ ] `python3Packages.pynzb` #550675
- [ ] `python3Packages.pyautogui` *xvfb-run*
- [ ] `python3Packages.cron-converter` *run 2 suites*
- [ ] `python3Packages.asynctest`
- [ ] `python3Packages.pypeg2`
- [ ] `pytrainer`
- [ ] `python3Packages.fastbencode` #606102
- [ ] `python3Packages.frilouz`
- [ ] `arxiv-latex-cleaner`
- [ ] `python3Packages.pypdf3`
- [ ] `python3Packages.regex`
- [ ] `python3Packages.pybloomfilter3`
- [ ] `python3Packages.pyscreeze`
- [ ] `graphene-hardened-malloc`
- [ ] `python3Packages.draftjs-exporter`
- [ ] `python-modules.pylev` https://github.com/NixOS/nixpkgs/pull/550529

- Dependant of https://github.com/NixOS/nixpkgs/pull/550521
  - [ ] `python3Packages.slob`
  - [ ] `python3Packages.ifconfig-parser`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550532
