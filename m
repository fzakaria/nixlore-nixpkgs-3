From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccache: create symlinks to gcc lib & include in ccache-links directory
Date: Wed, 09 Dec 2015 06:03:46 +0000
Message-ID: <11566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11566
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes compilation errors when using ccache wrapper:

```
cc1: error: /nix/store/19vvbsjs6l6j0r22albzhysxfvr94imf-ccache-links/lib/gcc/*/*/include-fixed: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11566
base-commit: 84c3b5f71fa9c5ee73a85a051be11319e6364ef3
