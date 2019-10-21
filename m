From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add SGX packages
Date: Mon, 21 Oct 2019 13:07:10 +0000
Message-ID: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds packages related to Intel SGX, in particular the driver, aesmd, and an enclave signing tool. Furthermore a protobuf version was added(3.0) required to run the aesmd daemon.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions: Arch Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bjornfor @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71529
base-commit: 021a5cc6ab13fc87dff57b46b90beee400cc6e34
