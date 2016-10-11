From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS builds on NixOS-16.09 but is marked as broken
Date: Tue, 11 Oct 2016 08:06:21 +0000
Message-ID: <19443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19443
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I just installed GHCJS on a recent nixos-16.09 using `{ allowBroken = true; }` and it succeeds to build:

```
nix-build -A haskell.compiler.ghcjs                    
/nix/store/kcwpwm0jl9sm33pvawp581a53s5lg8q4-ghcjs-0.2.0
```

So I think https://github.com/NixOS/nixpkgs/commit/8f07d4bd780a24dcf33be46d8cbfc6163fcdde0e can be reverted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19443
