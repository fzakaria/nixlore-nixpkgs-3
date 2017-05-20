From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.bitcoin-price-api: init at 0.0.4
Date: Sat, 20 May 2017 21:33:01 +0000
Message-ID: <25949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25949
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add myself to maintainers
- Add bitcoin-price-api 0.0.4

Tested with:
```
$ nix-repl
> :b python27Packages.bitcoin-price-api
> :b python35Packages.bitcoin-price-api
> :b python36Packages.bitcoin-price-api
$ nix-shell <project that needs this and ran that project's tests>
```
This is my first python contribution; I tried to follow the python md
instructions for contributing, but if there's anything else I should do or if
there are better ways to factor a Python package let me know!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25949
base-commit: a42c54057ffad42fdf007efe806a530a433cd452
