From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Thu, 12 Jan 2017 16:03:16 +0000
Message-ID: <21837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To address:
https://github.com/NixOS/nixpkgs/issues/66

And to document what actually worked for me while dealing with different python projects that required a virtualenv and compilation of external dependencies.


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21837
base-commit: e5dcce837a1a59491e1fc2bc6a479c1c51e2dfe0
