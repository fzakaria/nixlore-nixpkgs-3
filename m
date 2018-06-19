From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom (the game) crashes
Date: Tue, 19 Jun 2018 14:56:49 +0000
Message-ID: <42245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42245
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't use this package, but it should be marked broken or fixed. 

```
$ zoom
INTERPRETER PANIC - Unable to find game directory '/nix/store/7h97sf0fd9gjan2mxf5r22y975zw7hs9-zoom-1.1.5/share/zoom/games' (PC = #0)
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.14c248a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42245
