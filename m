From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Thu, 24 Dec 2026 11:28:20 +0000
Message-ID: <605735.c8031350348@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#issuecomment-8031350348
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605735`
Commit: [`896f653dcfc1ace46fc30d7a0f6c18fc8ca62b63`](https://github.com/NixOS/nixpkgs/commit/896f653dcfc1ace46fc30d7a0f6c18fc8ca62b63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/896f653dcfc1ace46fc30d7a0f6c18fc8ca62b63..pull/605735/head))
Merge: [`c7a5844f38325809fbd8c7229706b75423fd2dd3`](https://github.com/NixOS/nixpkgs/commit/c7a5844f38325809fbd8c7229706b75423fd2dd3)

Triggered by @doronbehar (10998835)
Logs: https://github.com/doronbehar/nixpkgs-review-gha/actions/runs/51064188386/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/6518zcad6vwqrbsr7nc0qh5s9frir3ns-python3.14-kicad-skip-0.2.5 \
  /nix/store/l2iimr60888xml1f6kfjx8xaiqa8hz57-python3.14-atopile-0.15.9 \
  /nix/store/wncdzni7zrlmkj9qh008pqgfgbjgff9s-python3.14-atopile-0.15.9-dist \
  /nix/store/fvvg7rmj0267nqfg0l5ilkkjswcgxjyv-python3.14-kicad-python-0.9.3 \
  /nix/store/0i42chs8swd570b6gj11sraybmzkd470-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/mr16zzx7p378hvpwhh163ld95abwgav9-python3.14-kicad-python-0.9.3-dist \
  /nix/store/1z8qydqks87m87iqpmyfijmb7acxm1sq-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/dw7lx42mkblhi6ld01ay24kwikdqwcds-python3.14-pynng-0.9.0 \
  /nix/store/pf299knmgivmkvya8g4xr8rvxx4w833n-python3.14-pynng-0.9.0-dist \
  /nix/store/fvlbx701ij71i12f0hzlixckk6a9j26s-python3.15-kicad-skip-0.2.5-dist \
  /nix/store/scvb71z13p46id88ghv11bln4hb52109-python3.15-kicad-skip-0.2.5 \
  /nix/store/56izaxj1mxgb8zlg5y1jm1f8c4awcsym-python3.14-kicad-skip-0.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/mgx69i9rq87qi9wkl6vdr6ir9m2shkk0-python3.14-kicad-skip-0.2.5 \
  /nix/store/srp302is6np9zwm7d059ip0x5721m520-python3.14-atopile-0.15.9 \
  /nix/store/2rghqna8z2j9zwlylfxz6bglw24bj8zx-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/c0lz9h4my0i3gcd34kvsx4b3za3nm4zh-python3.14-pynng-0.9.0 \
  /nix/store/mkmicbs0ah3f4jjmrr3sgdh0d8k7m9ba-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/plcrfsxm60mrn8p259hgdamy4c96w3dm-python3.14-kicad-python-0.9.3-dist \
  /nix/store/ax2ikirgidv41fhsxlf112ikiz6h3xvq-python3.15-kicad-skip-0.2.5 \
  /nix/store/zd2lni2cgfq5v71hdh9ybpcdpj5dy90m-python3.14-atopile-0.15.9-dist \
  /nix/store/l4xsbp6l1pxwp7pi7wk1cc0saa3cnkzp-python3.14-pynng-0.9.0-dist \
  /nix/store/9qbanz0g7d0lr6xrm92fs8605gbjlx8d-python3.15-kicad-skip-0.2.5-dist \
  /nix/store/fgydiw8qac708pvw8s467lmbl0zjs7i7-python3.14-kicad-python-0.9.3 \
  /nix/store/ajl8xfzm8krcsn7kmsx62cpw4n1bppy5-python3.14-kicad-skip-0.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/kcpg0lx6x0sik7b2yslni82w7mbizzzi-python3.15-kicad-skip-0.2.5-dist \
  /nix/store/lp5zdmlvxq671plk00slm03537ls2ks4-python3.15-kicad-skip-0.2.5 \
  /nix/store/v52lndx0jng2pnxip3vhqy5nwrvczb0d-python3.14-kicad-skip-0.2.5 \
  /nix/store/s785rpsdmxvwgk6373q6xp9v2phv51rh-python3.14-kicad-skip-0.2.5-dist
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- kicad-mcp-server
:white_check_mark: 6 packages built:

- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python315Packages.kicad-skip
- atopile (python314Packages.atopile)

---
### `aarch64-linux`
:x: 1 package failed to build:

- kicad-mcp-server
:white_check_mark: 6 packages built:

- atopile (python314Packages.atopile)
- python314Packages.atopile-kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python314Packages.kicad-python
- python315Packages.kicad-skip

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.pynng
:white_check_mark: 2 packages built:

- python314Packages.kicad-skip
- python315Packages.kicad-skip
