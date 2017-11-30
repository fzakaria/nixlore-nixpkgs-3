From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] pythonPackages.quandl: 3.0.0 -> 3.2.1
Date: Thu, 30 Nov 2017 13:03:17 +0000
Message-ID: <32202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32202
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1) Update the package to the current version (3.2.1 from 3.0.0)
2) Add Python 3.5 and 3.6 support in addition to 2.7
3) Enable build tests

###### Naming

The old package used was accessible via `Quandl`. I suggest
1) to use`quandl` (lowercase) as default name since it is consistent with
    - upstream ([quandl/quandl-python](https://github.com/quandl/quandl-python))
    - the package itself (`import quandl`)
2) to make the new package accessible as `Quandl` as well.

###### Things done

- [x] Tested using sandboxing 
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all pkgs that depend on this change
- [x] Tested the library
- [x] Fits [CONTRIBUTING.md]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32202
base-commit: 8bc0bf6785797e01b8c91d5201950b870b87c921
