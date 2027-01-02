From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pillow: 13.0.0 -> 13.1.0
Date: Sat, 02 Jan 2027 17:19:16 +0000
Message-ID: <610687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/13.1.0.html

Fixes:
CVE-2026-142585, CVE-2026-142586, CVE-2026-142588, CVE-2026-142580, CVE-2026-142574, CVE-2026-142573, CVE-2026-142553, CVE-2026-142584, CVE-2026-96639, CVE-2026-142579, CVE-2026-142587, CVE-2026-142571, CVE-2026-142572, CVE-2026-142570, CVE-2026-142578, GHSA-w37m-hjfq-wvq4, GHSA-c86h-2fc6-734c, GHSA-p28w-p7vm-22cm, GHSA-g42f-596c-mf62, GHSA-jpjh-pjxj-hp8v, GHSA-375h-33rc-p6rh, GHSA-4m52-9h75-r3vm, GHSA-p7hm-hcm6-gc93, GHSA-229x-jj9j-6gwm, GHSA-3q2h-v956-fqxj, GHSA-7qjr-cff2-jxr2, GHSA-r6mv-34jg-2fwx, GHSA-pvg3-6jhp-2j5p, GHSA-2hqh-xcjf-jx5j, GHSA-xqq3-92rm-2f2x, GHSA-2mv2-6rxm-pxmg, GHSA-wmhx-r7xc-58jg, GHSA-6ccx-vw4q-346m, GHSA-h73c-c434-q356, GHSA-jv95-ph56-wgwf, GHSA-jwph-w7x4-6fh2, GHSA-5p42-mqr3-2r4f, GHSA-563c-j578-x83w, GHSA-vr53-4jr3-wqr9, GHSA-wh89-q485-p269, GHSA-xgcg-j26j-9cjx, GHSA-44hh-2fpp-vhw3, GHSA-p476-ffjv-5q9c, GHSA-8rcr-7cj2-xmcw, GHSA-p3xv-58c2-3w3m, GHSA-77q8-r595-x3fr, GHSA-9vmq-4c8f-379r, GHSA-jpvm-hx5c-3wf7, GHSA-qwpp-xh2r-3h7h, GHSA-g645-5mch-g6m2, GHSA-64mv-q94j-gfhv, GHSA-999f-6j9x-c8w6, GHSA-283v-xvm8-vp7m, GHSA-4rqf-fphx-rc45, GHSA-qvp4-9gmv-w35x, GHSA-qcpw-j989-g2j2, GHSA-rhq5-r6pf-cv2q, GHSA-rjg8-4m37-7ghg, GHSA-c5xc-mg26-8vgg, GHSA-q6rh-j5cx-fh27, GHSA-rr9w-vmjp-9cg9, GHSA-g448-7j32-gr45, GHSA-q8wm-v6g3-2jrv, GHSA-r53j-g85x-rpw8, GHSA-xxc7-gpc5-3252, GHSA-rcrv-7985-v8q5, GHSA-3m3r-23q4-hjvq, GHSA-9m9q-v786-5655, GHSA-574q-h553-2x4f, GHSA-95g9-rf2j-4m93, GHSA-9q23-4h97-mcqj, GHSA-qx9p-2qwj-393w, GHSA-h38w-8m4m-f25r, GHSA-jp36-29mp-rh8p, GHSA-339v-w93h-x7g6, GHSA-rphq-c29h-7w4r, GHSA-rr9w-vmjp-9cg9, GHSA-fx8j-2qc8-xc4p, GHSA-3hfv-m8v2-67fr, GHSA-vr2p-4cch-2v3m, GHSA-2rf4-2grq-938h, GHSA-w5h7-qj5v-fh8v, GHSA-fw8c-6553-grr8, GHSA-7w5v-qc25-9wm2

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610687
base-commit: 31685235497e50397dbacfc00eeb63bf315a99f9
