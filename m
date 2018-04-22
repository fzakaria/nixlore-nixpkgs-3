From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.ListMoreUtilsXS.x86_64-darwin is broken
Date: Sun, 22 Apr 2018 23:28:25 +0000
Message-ID: <39350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39350
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant log:

```
Checking whether pureperl is required... no
Checking for cc... ld: unknown option: -mmacosx-version-min=10.10
Can't produce loadable XS module at inc/Config/AutoConf/LMU.pm line 73.

builder for '/nix/store/d7ls8w6maqiwa3rmjj93xix6wwfbipr6-perl-List-MoreUtils-XS-0.428.drv' failed with exit code 2
```

Don't know enough about Perl stuff to fix it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39350
