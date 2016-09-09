From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] postgrey: init at 1.36
Date: Fri, 09 Sep 2016 01:38:26 +0000
Message-ID: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Provide a postgrey package and service to use in mail servers
###### Things done
- Built on platform(s)
  - [x] NixOS
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Provide tighter integration with the postfix service (in progress for a later PR)

---

also init `Parse::Syslog` and `IO::Multiplex` perl dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18452
base-commit: deb32ec23fa34b354f683256f4a8f082f9987515
