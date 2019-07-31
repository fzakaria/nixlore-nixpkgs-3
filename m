From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: 75.0.3770.90 -> 76.0.3809.87
Date: Wed, 31 Jul 2019 10:19:10 +0000
Message-ID: <65633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65633
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://chromereleases.googleblog.com/2019/07/stable-channel-update-for-desktop_30.html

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested `chromium` and YouTube, audio, WebGL appear to work fine on two machines

Tested `chromiumDev` and YouTube, audio, WebGL appear to work fine

`chromiumBeta` points to the same version as `chromium`, I did not test other than confirming the build starts.

###### Notify maintainers

cc @bendlas @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65633
base-commit: 11aebf406fcc9442e19a27908523a050611b1ee8
