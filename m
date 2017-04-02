From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nomacs: init at 3.4
Date: Sun, 02 Apr 2017 23:34:14 +0000
Message-ID: <24580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add nomacs-3.4, a Qt-based image viewer.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24580
base-commit: 49aa2483e0a6ced59b46655c523e1399e27220d1
