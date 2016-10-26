From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 6
Date: Wed, 26 Oct 2016 10:43:33 +0000
Message-ID: <19884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19884
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last hunt](https://github.com/NixOS/nixpkgs/issues/19678).
## Notes on the list
1. The reports have been roughly grouped by the package name. This
   isn't perfect, but is intended to help identify if a whole group
   of reports is resolved already.
2. Some issues will be duplicated, because it affects multiple packages.
   For example, there are sometimes problems that impact thunderbird,
   and firefox. LWN might report in one vulnerability "thunderbird
   firefox". These names have been split to make sure both packages get
   addressed.
3. By each issue is a link to code search for the package name, and
   a Github search by filename. These are to help, but may not return
   results when we do in fact package the software. If a search
   doesn't turn up, please try altering the search criteria or
   looking in nixpkgs manually before asserting we don't have it.
# Instructions:
1. Triage a report: If we don't have the software or our version isn't
   vulnerable, tick the box or add a comment with the report number,
   stating it isn't vulnerable.
2. Fix the issue: If we do have the software and it is vulnerable,
   either leave a comment on this issue saying so, even open a pull
   request with the fix. If you open a PR, make sure to tag this
   issue so we can coordinate.
3. When an entire section is completed, move the section to the
   "Triaged and Resolved Issues" `details` block below.
## Upon Completion ...
- [x] Update https://github.com/NixOS/nixpkgs/issues/13515 with a
  summary.

Without further ado...
### Assorted (7 issues)
- [x] [`#703983`](https://lwn.net/Vulnerabilities/703983/) ([search](http://search.nix.gsc.io/?q=epiphany&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=epiphany+in%3Apath&type=Code))  epiphany: unspecified
- [x] [`#704470`](https://lwn.net/Vulnerabilities/704470/) ([search](http://search.nix.gsc.io/?q=libX11&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libX11+in%3Apath&type=Code))  libX11: insufficient validation
- [x] [`#704249`](https://lwn.net/Vulnerabilities/704249/) ([search](http://search.nix.gsc.io/?q=openslp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openslp+in%3Apath&type=Code))  openslp: code execution
- [x] [`#703983`](https://lwn.net/Vulnerabilities/703983/) ([search](http://search.nix.gsc.io/?q=webkitgtk4&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=webkitgtk4+in%3Apath&type=Code))  epiphany: unspecified
- [ ] [`#703767`](https://lwn.net/Vulnerabilities/703767/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
- [x] [`#703987`](https://lwn.net/Vulnerabilities/703987/) ([search](http://search.nix.gsc.io/?q=asterisk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=asterisk+in%3Apath&type=Code))  asterisk: denial of service
- [x] [`#703975`](https://lwn.net/Vulnerabilities/703975/) ([search](http://search.nix.gsc.io/?q=java-1.8.0-openjdk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=java-1.8.0-openjdk+in%3Apath&type=Code))  java-1.8.0-openjdk: multiple vulnerabilities
### kernel (2 issues)
- [x] [`#704120`](https://lwn.net/Vulnerabilities/704120/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: multiple vulnerabilities
- [x] [`#704469`](https://lwn.net/Vulnerabilities/704469/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: denial of service

---
## Total remaining: 9

---

**Triaged and Resolved Issues**
### Assorted (10 issues)
- [x] [`#704466`](https://lwn.net/Vulnerabilities/704466/) ([search](http://search.nix.gsc.io/?q=php&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php+in%3Apath&type=Code))  php: multiple vulnerabilities
- [x] [`#704467`](https://lwn.net/Vulnerabilities/704467/) ([search](http://search.nix.gsc.io/?q=php-pecl-zip&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php-pecl-zip+in%3Apath&type=Code))  php-pecl-zip: multiple vulnerabilities
- [x] [`#704248`](https://lwn.net/Vulnerabilities/704248/) ([search](http://search.nix.gsc.io/?q=bind&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bind+in%3Apath&type=Code))  bind: denial of service
- [x] [`#704589`](https://lwn.net/Vulnerabilities/704589/) ([search](http://search.nix.gsc.io/?q=mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql+in%3Apath&type=Code))  mysql: multiple unspecified vulnerabilities
- [x] [`#703978`](https://lwn.net/Vulnerabilities/703978/) ([search](http://search.nix.gsc.io/?q=dwarfutils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dwarfutils+in%3Apath&type=Code))  dwarfutils: three vulnerabilities
- [x] [`#704586`](https://lwn.net/Vulnerabilities/704586/) ([search](http://search.nix.gsc.io/?q=virtualbox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=virtualbox+in%3Apath&type=Code))  virtualbox: multiple unspecified vulnerabilities
- [x] [`#704468`](https://lwn.net/Vulnerabilities/704468/) ([search](http://search.nix.gsc.io/?q=kdump&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kdump+in%3Apath&type=Code))  kdump: denial of service
- [x] [`#703977`](https://lwn.net/Vulnerabilities/703977/) ([search](http://search.nix.gsc.io/?q=tor&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tor+in%3Apath&type=Code))  tor: denial of service
- [x] [`#703979`](https://lwn.net/Vulnerabilities/703979/) ([search](http://search.nix.gsc.io/?q=libgd2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgd2+in%3Apath&type=Code))  libgd2: two vulnerabilities
- [x] [`#703984`](https://lwn.net/Vulnerabilities/703984/) ([search](http://search.nix.gsc.io/?q=libgit2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgit2+in%3Apath&type=Code))  libgit2: two vulnerabilities
### qemu (2 issues)
- [x] [`#704471`](https://lwn.net/Vulnerabilities/704471/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: denial of service
- [x] [`#703985`](https://lwn.net/Vulnerabilities/703985/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: three vulnerabilities

## Total done: 12

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19884
