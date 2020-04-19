From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linux: bump stable versions (5.6.4 -> 5.6.5 & 5.5.17 -> 5.5.18)
Date: Sun, 19 Apr 2020 22:38:24 +0000
Message-ID: <85586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85586
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bumps stable versions `5.6.4` -> `5.6.5` and `5.5.17` -> `5.5.18`.
`5.6.5` built and booted successfully on my machine.

Ran `pkgs/os-specific/linux/kernel/update.sh` which brought in the commits with the patches. Please tell me if I did something wrong :+1: 

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85586
base-commit: ec2710b0d750069f594b89f47006c21c6e074dca
