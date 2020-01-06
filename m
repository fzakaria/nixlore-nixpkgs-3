From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anarchism: init at 15.3-1
Date: Mon, 06 Jan 2020 05:02:22 +0000
Message-ID: <77009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77009
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I talked to someone about NixOS at the 36C3 and we discovered that this package is missing.

It is a FAQ about anarchism that was originally packaged for debian and can be found in many debian derivations and AUR. https://repology.org/project/anarchism/versions

Ever wanted to install anarchism on your system? Now you can also on NixOS!

It includes HTML and Markdown files, an icon and desktop file. So you can open it in your browser from the menu.

![Screenshot from 2020-01-06 05-47-23](https://user-images.githubusercontent.com/91113/71796145-ab207b80-3049-11ea-91e2-b4efb6b2394a.png)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77009
base-commit: 5961f211f3bcc28f878975489690013ee3e18be6
