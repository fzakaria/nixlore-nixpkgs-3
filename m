From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Sun, 27 Dec 2026 11:39:19 +0000
Message-ID: <605735.c8119410719@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#issuecomment-8119410719
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605735`
Commit: [`4812f30568e4dd75ccda11963d26c4df169876cf`](https://github.com/NixOS/nixpkgs/commit/4812f30568e4dd75ccda11963d26c4df169876cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4812f30568e4dd75ccda11963d26c4df169876cf..pull/605735/head))
Merge: [`f3740080f4a2953db274dbde60f8eb0b22bedaa1`](https://github.com/NixOS/nixpkgs/commit/f3740080f4a2953db274dbde60f8eb0b22bedaa1)

Triggered by @doronbehar (10998835)
Logs: https://github.com/doronbehar/nixpkgs-review-gha/actions/runs/52099939790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/zny46i5vz8f71wgp81ilgc1pys7x47fx-kicad-mcp-server-2.10.0 \
  /nix/store/6518zcad6vwqrbsr7nc0qh5s9frir3ns-python3.14-kicad-skip-0.2.5 \
  /nix/store/1a08yy4hqkrhn8wd8hpyzbsxiaq3h9bd-python3.14-atopile-0.15.9 \
  /nix/store/h6skc6vkyri4235l707z7dw9p4lkb2rg-python3.14-atopile-0.15.9-dist \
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
  /nix/store/4k1gws1ksyqh6axr861bbad01wmdc4h6-python3.14-atopile-0.15.9 \
  /nix/store/2rghqna8z2j9zwlylfxz6bglw24bj8zx-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/c0lz9h4my0i3gcd34kvsx4b3za3nm4zh-python3.14-pynng-0.9.0 \
  /nix/store/mkmicbs0ah3f4jjmrr3sgdh0d8k7m9ba-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/plcrfsxm60mrn8p259hgdamy4c96w3dm-python3.14-kicad-python-0.9.3-dist \
  /nix/store/ax2ikirgidv41fhsxlf112ikiz6h3xvq-python3.15-kicad-skip-0.2.5 \
  /nix/store/f6fapavqd65wd4zbp6bvx3hanrl25b92-python3.14-atopile-0.15.9-dist \
  /nix/store/l4xsbp6l1pxwp7pi7wk1cc0saa3cnkzp-python3.14-pynng-0.9.0-dist \
  /nix/store/9qbanz0g7d0lr6xrm92fs8605gbjlx8d-python3.15-kicad-skip-0.2.5-dist \
  /nix/store/57h2pfhc0f84lifaa4x9vkcvkj90xlgw-kicad-mcp-server-2.10.0 \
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
  /nix/store/ww6wqkcqpb0by9myzzhdn8hfw3skavmc-python3.14-kicad-python-0.9.3 \
  /nix/store/bz5i0zn098sy41vzsc4vjw41bgsnzr92-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/lp5zdmlvxq671plk00slm03537ls2ks4-python3.15-kicad-skip-0.2.5 \
  /nix/store/v52lndx0jng2pnxip3vhqy5nwrvczb0d-python3.14-kicad-skip-0.2.5 \
  /nix/store/17hyx0s83cvyc6wy79ykb5rghq73f1va-python3.14-pynng-0.9.0 \
  /nix/store/aq6c2fcvi045qs0fjph290lhjb0q2ygl-python3.14-pynng-0.9.0-dist \
  /nix/store/rm5lisvcn7k86927495r4737f45w6vdq-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/3pbmv3lxkc24rcmfjbf2naaim98vzzfs-python3.14-kicad-python-0.9.3-dist \
  /nix/store/s785rpsdmxvwgk6373q6xp9v2phv51rh-python3.14-kicad-skip-0.2.5-dist
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- kicad-mcp-server
- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python315Packages.kicad-skip
- atopile (python314Packages.atopile)

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- kicad-mcp-server
- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python315Packages.kicad-skip
- atopile (python314Packages.atopile)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python315Packages.kicad-skip
