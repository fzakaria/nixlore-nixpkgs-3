From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Removes old logo use by changing the backgrounds used
Date: Wed, 29 Aug 2018 04:01:22 +0000
Message-ID: <45731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45731
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

![image](https://user-images.githubusercontent.com/132835/44764501-0d946e00-ab1e-11e8-9e70-5731528bb842.png)

![image](https://user-images.githubusercontent.com/132835/44764524-28ff7900-ab1e-11e8-9eee-98556da9aaa5.png)

They are the defaults used *in an installed system*.

Need I say more?

This also adds a set of necessary options to the grub2 module.

The PR in nixos-artwork does not strictly needs to be merged beforehand, but should be merged at the same time. This is using the GitHub feature where commit hashes of forks can be used in the source repository.

 * https://github.com/NixOS/nixos-artwork/pull/34

This partially addresses #11305

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ⬜ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) → **lightdm screenshot from the ligthdm test**
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ⬜ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45731
base-commit: 34e60f3ccb9d486b869dd1f1b36006f053a02aa1
