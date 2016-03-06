From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildStackPackage: Fix path to generic-stack-builder.nix.
Date: Sun, 06 Mar 2016 09:38:59 +0000
Message-ID: <13709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13709
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
error: getting status of
‘/home/user/nixpkgs/pkgs/development/development/haskell-modules/generic-stack-builder.nix’:
No such file or directory
```

This error slipped in following a last minute change of location of
this function.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13709
base-commit: 54c7ef17a913fde534a22edbe5557aa24d1f4847
