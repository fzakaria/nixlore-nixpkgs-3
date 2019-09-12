From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: Enable X86_AMD_PLATFORM_DEVICE (19.09 backport)
Date: Thu, 12 Sep 2019 15:07:30 +0000
Message-ID: <68589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68589
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is needed to get the touchpad working on my Acer Nitro laptop.
Backport of #68312 (looks like it just missed the window to get in)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @NeQuissimus @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68589
base-commit: bcc9f756e9b056810f4a5549bc3bd78614a2fa0b
