From: "s1lvester" <s1lvester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] keepassx2-http: init at 2.0.2 | github fork with http-module
Date: Tue, 16 Aug 2016 12:47:17 +0000
Message-ID: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

keepassX2 is an qt-based frontend for kdbx-files. Compared with keepass (which offers an http-interface for browser integration via plugin) we don't need to run mono to use keepass2 files.
kepassX2 however doesn't provide broser-integration, so good people like [droidmonkey](https://github.com/droidmonkey/keepassx_http) patched the http-plugin into keepassX. So this is basically a derivation of the keepassX-Code with additional functionality.
###### Things done
- [X] Tested using sandboxing
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17778
base-commit: 8d4de4fe4f4144a9794d4a94a092507313da6678
