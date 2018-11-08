From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elmPackages.elm-0.19 is elm-0.18
Date: Thu, 08 Nov 2018 22:50:16 +0000
Message-ID: <49953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49953
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I want to install elm-0.19 from 18.09 nix says it is version 0.19 but it is 0.18


### Steps to reproduce

```
$> nix-shell -p elmPackages.elm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz
unpacking 'https://github.com/NixOS/nixpkgs/archive/18.09.tar.gz'...
these paths will be fetched (2.18 MiB download, 13.70 MiB unpacked):
  /nix/store/m4mx8yhbfscq34gfpplgn6f47l710i79-elm-0.19.0
copying path '/nix/store/m4mx8yhbfscq34gfpplgn6f47l710i79-elm-0.19.0' from 'https://cache.nixos.org'...

$> elm --version
0.18.0
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.git.06fb025 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(palo): `""`
 - channels(root): `"nixos-18.03.133245.d16a7abceb7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49953
