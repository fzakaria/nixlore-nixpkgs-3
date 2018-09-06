From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyperscrypt-font: init at 1.1
Date: Thu, 06 Sep 2018 20:00:33 +0000
Message-ID: <46198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46198
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Interesting Libre font by French font artist Jérémy Landes from StudioTriple.fr

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46198
base-commit: 6d81d8254c56ea3820a5daa339b31915d2c73580
