From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Options json
Date: Wed, 27 Aug 2014 11:28:28 +0000
Message-ID: <3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3811
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This add a derivation which would be used by hydra and can be used locally for improving our tools around NixOS.  A tool can get the list of option as follow:

```
$ cd .../nixos
$ nix-build -A config.system.build.manual.options -o options
$ ls options/share/doc/nixos/
options.json  options.xml
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3811
base-commit: 476b94a34dbdc37379e7f3d6fb1dd02d1d2852b5
