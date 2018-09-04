From: "rschardt" <rschardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Chordbook: init at 0.1
Date: Tue, 04 Sep 2018 21:16:19 +0000
Message-ID: <46066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46066
X-GitHub-Login: rschardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to learn how to add a stack-application to nixpkgs and i would be happy if people could use my code as a template or if they are interested in the application itself.

The Chordbook-Application is a hobby-project of mine.
It is a web-application which allows to memorize Guitar-Chords and i also want to extend it with features as i progress with my guitar training.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/46066
base-commit: 8dc63ce9aa40614218728fc265121cb2e1dbbc80
