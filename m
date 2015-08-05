From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages: add vicious module
Date: Wed, 05 Aug 2015 20:13:17 +0000
Message-ID: <9132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9132
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vicious is a module for creating widgets on window managers.
This commit adds the library and a wrapper lua file for easy importing.

I use the library with the awesome window manager via luaModules:

```
services.xserver.windowManager.awesome.luaModules = [
  pkgs.luaPackages.vicious
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9132
base-commit: 4d22b539b81b0fac713e8d211f09fc5b2a792532
