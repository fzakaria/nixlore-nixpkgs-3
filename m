From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.66.0 -> 0.71.0
Date: Fri, 27 Nov 2026 06:52:29 +0000
Message-ID: <593496.c7211927151@nixpkgs.nixlore.dev>
In-Reply-To: <593496@nixpkgs.nixlore.dev>
References: <593496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593496#issuecomment-7211927151
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127065229.032e61zMLOM_9gkTT_mStezHokvyEysQinZIusezc4Q@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593496`
Commit: [`f6d8c46d2df9aaf011e07d56daf1decd1ed9dd2e`](https://github.com/NixOS/nixpkgs/commit/f6d8c46d2df9aaf011e07d56daf1decd1ed9dd2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6d8c46d2df9aaf011e07d56daf1decd1ed9dd2e..pull/593496/head))
Merge: [`2c78c7060cc1b93744236047af508624a8fd2a2a`](https://github.com/NixOS/nixpkgs/commit/2c78c7060cc1b93744236047af508624a8fd2a2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45945741336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zm2716gm3bn148d99cdkfjlghni8cv7q-belle-sip-5.5.36 \
  /nix/store/n0bqifsrh81h3ka7vanq007hgwj1s749-falco-0.45.2 \
  /nix/store/b32l3skipi3j7yzm4hz1fs84yqyqdcys-shadps4-0.21.0 \
  /nix/store/jzay67ah8cmis5b4q69gn14h735rl1sf-zeal-0.9.2 \
  /nix/store/g7b156bpz4pi8ylyly4kb7vlqdz4hzxk-shadps4-qtlauncher-0-unstable-2026-10-31 \
  /nix/store/a6anq99nv5l00gk81jjcdlr9aqvi9i97-beammp-launcher-2.8.1 \
  /nix/store/1gg2797syl3z3ics799ks84yq9g82mfz-bb-launcher-16.13 \
  /nix/store/5js2ki84yj4g3cnf3drh81zrrxzmlbll-linphone-desktop-6.2.4 \
  /nix/store/5h183yfq1ccpgddyg2iss91v891w96na-httplib-0.67.0 \
  /nix/store/n01yynhixjsdpyr94pfsfihsiq91jss4-descent3-unwrapped-1.5.0-beta-unstable-2026-11-10 \
  /nix/store/bim6w745rc62s3idd6wnb090wqvq97fr-liblinphone-5.5.36 \
  /nix/store/nfijygwb7ahm4khh8m68dylvc67f5imh-azahar-2126.2 \
  /nix/store/c6ic8zn6q90lg7cg0l2k5hay3yi7xzl2-descent3-1.5.0-beta-unstable-2026-11-10 \
  /nix/store/7g75z0d015lqk2hdczxhvdcf3xn097zw-lime-5.5.36
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5d1g2fnw84jwh3f9b3b0x0mkdanyd21b-httplib-0.67.0 \
  /nix/store/82b0rlpic9ycnwh47a6x8rqxp3lai6kl-descent3-1.5.0-beta-unstable-2026-11-10 \
  /nix/store/3wd9xxnlsmrdrd6nmkc43zvnm1pmnmfx-linphone-desktop-6.2.4 \
  /nix/store/6ly07al5m2mzrrsp5vw72cz4cminzg78-falco-0.45.2 \
  /nix/store/dm3rgmimh99fm1s2j9dgicny005pa26f-lime-5.5.36 \
  /nix/store/lpfl04v49kxykhbqxawjc8x0ldqzpqmc-liblinphone-5.5.36 \
  /nix/store/152xrj9hmj1mgw0cgd3nnykqnvvf6w99-azahar-2126.2 \
  /nix/store/5jgdfg5rwabnag9dcy3h3s5dizi5ykca-belle-sip-5.5.36 \
  /nix/store/vhj2s2cxfbx6mjw40q005lsq8h9x7a1h-beammp-launcher-2.8.1 \
  /nix/store/mir89v4ib0nsw8a61hs67xgmq1kcladf-zeal-0.9.2 \
  /nix/store/xjs2wnlkkwcl3qbd4nvx69mic5nrk01s-descent3-unwrapped-1.5.0-beta-unstable-2026-11-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4gv389x4w4k7njia5958m5dj04dazvn-httplib-0.67.0 \
  /nix/store/5k0bsnqgvbi7zxysdqswf10dmkp053pb-zeal-0.9.2 \
  /nix/store/dsm08i1ixqycnfpn8qdgppzgcig9hvwf-azahar-2126.2
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- beammp-launcher
- descent3
- descent3-unwrapped
- falco
- httplib
- linphonePackages.belle-sip
- bb-launcher
- linphonePackages.lime
- linphonePackages.liblinphone
- shadps4
- linphonePackages.linphone-desktop
- shadps4-qtlauncher
- zeal
- azahar

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- beammp-launcher
- descent3-unwrapped
- descent3
- httplib
- linphonePackages.belle-sip
- falco
- linphonePackages.lime
- linphonePackages.liblinphone
- azahar
- zeal
- linphonePackages.linphone-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- azahar
- httplib
- zeal
