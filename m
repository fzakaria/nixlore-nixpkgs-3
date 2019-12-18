From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] monitor: init at 0.6.1
Date: Wed, 18 Dec 2019 21:11:27 +0000
Message-ID: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add more curated apps from Elementary OS app store for Pantheon Desktop.

###### Things done

 Everything seems to work fine, except for the Wingpanel indicator. As I've understood, there should be one (as far as the option is checked), but unfortunately nothing appears for me.

Note that I haven't tested the app on ElementaryOS to see what the indicator should look like.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75897
base-commit: 776893e4d693ffa9e8dc9e94fb14afcbeab2a7e1
