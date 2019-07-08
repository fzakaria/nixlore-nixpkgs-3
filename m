From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.flask-caching: 1.4.0 -> 1.7.2
Date: Mon, 08 Jul 2019 06:01:40 +0000
Message-ID: <64435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64435
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Just updating packages from repology

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
[21 built, 213 copied (153.3 MiB), 27.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64435
24 package were build:
buku papis python27Packages.azure-cli-core python27Packages.flask-caching python27Packages.flask-common python27Packages.graphite_api python27Packages.habanero python27Packages.httpbin python27Packages.influxgraph python27Packages.knack python27Packages.pytest-httpbin python27Packages.pytest-xprocess python27Packages.vcrpy python37Packages.azure-cli-core python37Packages.flask-caching python37Packages.flask-common python37Packages.graphite_api python37Packages.habanero python37Packages.httpbin python37Packages.influxgraph python37Packages.knack python37Packages.pytest-httpbin python37Packages.pytest-xprocess python37Packages.vcrpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64435
base-commit: 2eb3dd206d174941d5abfb92702eabe56755087d
