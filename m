From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: winemaker (part of wine) references /usr/bin/perl
Date: Fri, 28 Dec 2018 20:15:22 +0000
Message-ID: <53020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53020
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
/nix/store/kvjkhj38wgb4gv1k0vdjzsv869lmkm7p-wine-3.0.2/bin/winemaker: /usr/bin/perl: bad interpreter: No such file or directory
```
### Steps to reproduce

`nix-shell -p wine --command winemaker`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1810.c840631fe20 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1819.76aafbf4bf4"`
 - channels(tdeo): `"nixos-18.09.1819.76aafbf4bf4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53020
