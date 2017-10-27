From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanboard: 1.0.46 -> 1.0.48
Date: Fri, 27 Oct 2017 16:45:40 +0000
Message-ID: <30869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30869
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New upstream release available, includes fixes for CVE-2017-15195, CVE-2017-15196, CVE-2017-15197, CVE-2017-15198, CVE-2017-15199, CVE-2017-15200, CVE-2017-15201, CVE-2017-15202, CVE-2017-15203, CVE-2017-15204, CVE-2017-15205, CVE-2017-15206, CVE-2017-15207, CVE-2017-15208, CVE-2017-15209, CVE-2017-15210, CVE-2017-15211, CVE-2017-15212 as part of 1.0.47 release.

- [1.0.47 changelog](https://kanboard.net/news/version-1.0.47)
- [1.0.48 changelog](https://kanboard.net/news/version-1.0.48)

/cc @fpletz

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30869
base-commit: a924cd2bebf71ac17dc5645246c9d8fe5b02814c
