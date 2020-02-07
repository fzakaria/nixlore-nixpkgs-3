From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/update-python-libraries: cannot update babelgladeextractor
Date: Fri, 07 Feb 2020 03:51:32 +0000
Message-ID: <79411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix run -f '<nixpkgs>' '(with import <nixpkgs> {}; python3.withPackages(ps: with ps; [ packaging requests toolz ]))' -c python ~/Projects/nixpkgs/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py ~/Projects/nixpkgs/pkgs/development/python-modules/babelgladeextractor/default.nix
INFO:root:Updating packages...
WARNING:root:Path /home/jtojnar/Projects/nixpkgs/pkgs/development/python-modules/babelgladeextractor/default.nix: found too many values for pname
INFO:root:Finished updating packages.
INFO:root:0 package(s) updated
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79411
