From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: wrong message on destroy
Date: Fri, 24 Jul 2015 01:58:57 +0000
Message-ID: <8968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8968
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-container: wrong message on destroy 

```
$ sudo nixos-container create test
host IP is 10.233.1.1, container IP is 10.233.1.2
these derivations will be built:
...
$ nixos-container destroy test
/run/current-system/sw/bin/nixos-container: cannot destroy declarative container (remove it from your configuration.nix instead)
$ sudo nixos-container destroy test
$
```

I have one declarative container, but it is definitely not `test`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8968
