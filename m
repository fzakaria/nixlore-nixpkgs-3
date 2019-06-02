From: "jeromebaum" <jeromebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dvc: init at 0.41.3
Date: Sun, 02 Jun 2019 20:45:14 +0000
Message-ID: <62536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62536
X-GitHub-Login: jeromebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To add the "dvc" app to nixpkgs. See https://dvc.org for a description of dvc and its use-cases.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
    - Tested execution of `dvc` executable but not the other binary files.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
    - I don't know how to add the meta attribute.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62536
base-commit: 510a167a914c24f80653c0708ed951060b72ab44
