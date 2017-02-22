From: "tlotze" <tlotze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cmus: enable opus support (re #23051)
Date: Wed, 22 Feb 2017 23:40:32 +0000
Message-ID: <23092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23092
X-GitHub-Login: tlotze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Opus support was enabled since it didn't work in the past; I found it to be working when I gave it a try now.

###### Things done

- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @oxij

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23092
base-commit: df4c0aeff864f8d3308afc1f4386895fcd3e990d
