From: "cinemast" <cinemast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop is not installable
Date: Tue, 30 Apr 2019 20:41:47 +0000
Message-ID: <60533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60533
X-GitHub-Login: cinemast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
joplin-desktop is not installable resulting in the error message:

`error: selector 'joplin-desktop' matches no derivations`

### Steps to reproduce
`nix-env -i joplin-desktop`

## Technical details
```
these paths will be fetched (0.06 MiB download, 0.31 MiB unpacked):
  /nix/store/1gw1mzd1dgxv9jl9292cy89agkn6igcw-bash-interactive-4.4-p23-dev
  /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux
copying path '/nix/store/1gw1mzd1dgxv9jl9292cy89agkn6igcw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1, nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60533
