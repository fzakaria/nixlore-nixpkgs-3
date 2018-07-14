From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: 67.0.3396.87 -> 67.0.3396.99
Date: Sat, 14 Jul 2018 20:11:47 +0000
Message-ID: <43539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43539
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New stable version with some minor [fixes](https://chromium.googlesource.com/chromium/src/+log/67.0.3396.87..67.0.3396.99?pretty=fuller&n=10000) is out for quite [some time](https://chromereleases.googleblog.com/2018/06/stable-channel-update-for-desktop_25.html) (20 days), so stable bump is long overdue.

Also fix issues with Beta (68) and Dev (69).

I checked out resulting Stable, Beta and Dev binaries by watching some YouTube with them.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43539
base-commit: 1727513d4dfa49e6c7ba36bd5c592c7979d3904e
