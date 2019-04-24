From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] pythonPackages: fix missing PyPI references
Date: Wed, 24 Apr 2019 07:34:38 +0000
Message-ID: <60147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60147
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* pythonPackages.pyev: drop: PyPI package removed
* pythonPackages.python3pika: drop: unmaintained
* pythonPackages.area53: drop: PyPI package removed
* pythonPackages.eggdeps: fix PyPI name
* pythonPackages.mp2: fix PyPI name
* pythonPackages.mrbob: fix PyPI name
* pythonPackages.pyaudio: fix PyPI name
* pythonPackages.pymysqlsa: fix PyPI name
* pythonPackages.pystache: fix pname
* pythonPackages.setproctitle: fix PyPI name

PD. elpy package was also removed from PyPI https://github.com/jorgenschaefer/elpy/issues/1583, I'm going to remove it in another PR

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60147
base-commit: 12b82b1a06f106740da0fa0d290b817b494a1fd2
