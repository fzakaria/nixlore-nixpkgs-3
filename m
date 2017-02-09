From: "terretta" <terretta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli: 1.11.35 -> 1.11.45, botocore: 1.4.92 -> 1.5.8
Date: Thu, 09 Feb 2017 22:47:01 +0000
Message-ID: <22605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22605
X-GitHub-Login: terretta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating both at once as users expect these to stay in sync.

###### Motivation for this change

Out of date.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22605
base-commit: ca8fb930b14e6cdf221c582bac5fb8edb1919f90
