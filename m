From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 3
Date: Wed, 05 Oct 2016 11:04:15 +0000
Message-ID: <19253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19253
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our last [hunt](https://github.com/NixOS/nixpkgs/issues/19075).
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

Without further ado...
### Assorted (15 issues)
- [x] [`#702222`](https://lwn.net/Vulnerabilities/702222/) ([search](http://search.nix.gsc.io/?q=vfrnav&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vfrnav+in%3Apath&type=Code))  vrfnav: unspecified
- [x] [`#702312`](https://lwn.net/Vulnerabilities/702312/) ([search](http://search.nix.gsc.io/?q=python-twisted-web&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-twisted-web+in%3Apath&type=Code))  python-twisted-web: HTTP proxy redirect
- [x] [`#702317`](https://lwn.net/Vulnerabilities/702317/) ([search](http://search.nix.gsc.io/?q=openjpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg+in%3Apath&type=Code))  openjpeg: denial of service
- [x] [`#702553`](https://lwn.net/Vulnerabilities/702553/) ([search](http://search.nix.gsc.io/?q=libcryptopp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libcryptopp+in%3Apath&type=Code))  libcryptopp: information disclosure
- [x] [`#702224`](https://lwn.net/Vulnerabilities/702224/) ([search](http://search.nix.gsc.io/?q=clamav&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=clamav+in%3Apath&type=Code))  clamav: three code execution flaws
- [x] [`#702552`](https://lwn.net/Vulnerabilities/702552/) ([search](http://search.nix.gsc.io/?q=freerdp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=freerdp+in%3Apath&type=Code))  freerdp: denial of service
- [x] [`#702551`](https://lwn.net/Vulnerabilities/702551/) ([search](http://search.nix.gsc.io/?q=libdbd-mysql-perl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libdbd-mysql-perl+in%3Apath&type=Code))  libdbd-mysql-perl: denial of service
- [x] [`#702477`](https://lwn.net/Vulnerabilities/702477/) ([search](http://search.nix.gsc.io/?q=openssh&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssh+in%3Apath&type=Code))  openssh: null pointer dereference
- [x] [`#702474`](https://lwn.net/Vulnerabilities/702474/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
- [x] [`#702476`](https://lwn.net/Vulnerabilities/702476/) ([search](http://search.nix.gsc.io/?q=community-mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=community-mysql+in%3Apath&type=Code))  community-mysql: unspecified
- [x] [`#702225`](https://lwn.net/Vulnerabilities/702225/) ([search](http://search.nix.gsc.io/?q=systemd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=systemd+in%3Apath&type=Code))  systemd: denial of service
- [x] [`#702314`](https://lwn.net/Vulnerabilities/702314/) ([search](http://search.nix.gsc.io/?q=c-ares&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=c-ares+in%3Apath&type=Code))  c-ares: code execution
- [x] [`#702475`](https://lwn.net/Vulnerabilities/702475/) ([search](http://search.nix.gsc.io/?q=bash&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bash+in%3Apath&type=Code))  bash: code execution
- [x] [`#702315`](https://lwn.net/Vulnerabilities/702315/) ([search](http://search.nix.gsc.io/?q=chicken&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chicken+in%3Apath&type=Code))  chicken: two vulnerabilities
- [x] [`#702316`](https://lwn.net/Vulnerabilities/702316/) ([search](http://search.nix.gsc.io/?q=php-adodb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php-adodb+in%3Apath&type=Code))  php-adodb: SQL injection

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19253
