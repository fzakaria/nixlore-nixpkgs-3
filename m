From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-black: 0.3.7 -> 0.3.8
Date: Mon, 10 Feb 2020 22:03:09 +0000
Message-ID: <79767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
routine update

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

failure broken on master
```
[45 built (1 failed), 543 copied (1985.0 MiB), 479.2 MiB DL]
error: build of '/nix/store/n290g530b5g3xdpin7nd17i9mnmj1khr-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79767
1 package failed to build:
topydo

37 package built:
aws-sam-cli buku ceph ceph-client cookiecutter errbot fava flexget libceph mailman-web mnemosyne python37Packages.arrow python37Packages.backports_functools_lru_cache python37Packages.cheroot python37Packages.cherrypy python37Packages.django-q python37Packages.hyperkitty python37Packages.ics python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_functools python37Packages.jaraco_logging python37Packages.jaraco_text python37Packages.jinja2_time python37Packages.mesa python37Packages.portend python37Packages.pyalgotrade python37Packages.pytest-black python37Packages.rainbowstream python37Packages.stravalib python37Packages.tempora python37Packages.ws4py python37Packages.zerobin rapid-photo-downloader samba4Full tribler watson
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79767
base-commit: 9a0e92512c8aa27828447bad1d8c13f4979dff0c
