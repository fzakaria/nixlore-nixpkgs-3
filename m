From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Thu, 23 May 2019 01:25:26 +0000
Message-ID: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I threw this together quickly so haven't really given any thought into how this would impact upgrading existing installations. I just wanted to get the code out there so I could get some feedback sooner rather than later. Feedback (positive or negative) appreciated.

NOTE: Best to review this commit by commit. If you think this should be broken up into multiple PRs I probably agree with you and can do so.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61923
base-commit: 30e9ae11b610a1c2040b48144aa34d048b025693
