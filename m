From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command-t fails to build
Date: Sun, 25 Jun 2017 23:05:45 +0000
Message-ID: <26862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26862
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
unpacking source archive /nix/store/pqcpp59h34adnk3j4sfw2y5a5c7hxp8r-command-t-3f0d21a
source root is command-t-3f0d21a
patching sources
configuring
building
/tmp/nix-build-vimplugin-command-t-2017-06-08.drv-0/command-t-3f0d21a/ruby/command-t /tmp/nix-build-vimplugin-command-t-2017-06-08.drv-0/command-t-3f0d21a
ruby: No such file or directory -- extconf.rb (LoadError)
builder for ‘/nix/store/19cfg329b42y88pjxw9mvqhacj0inxhm-vimplugin-command-t-2017-06-08.drv’ failed with exit code 1
```


### Steps to reproduce
`nixos-rebuild switch --upgrade --fallback`


## Technical details

* System: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre109180.0d4431cfe9"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26862
