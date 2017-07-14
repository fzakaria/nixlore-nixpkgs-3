From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Fri, 14 Jul 2017 08:44:08 +0000
Message-ID: <27378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To add [django-extensions](https://github.com/django-extensions/django-extensions) to python-modules

###### Things done

- [X] Tested using sandboxing : [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested installation : `nix-shell -I nixpkgs=/nix/nixpkgs -p python27Packages.django_extensions python36Packages.django_extensions`
- [X] Tested execution : tested `manage.py` with `shell_plus` and `graph_models`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27378
base-commit: 9f4750d930d55f205eff7eeea22fea023f1adf5d
