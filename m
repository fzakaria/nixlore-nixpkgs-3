From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.conda-libmamba-solver: 26.4.2 -> 26.12.0
Date: Fri, 30 Oct 2026 23:04:07 +0000
Message-ID: <537483.c6535355024@nixpkgs.nixlore.dev>
In-Reply-To: <537483@nixpkgs.nixlore.dev>
References: <537483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537483#issuecomment-6535355024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030230407.NL1Wf13nNIl4dQE9SKvOWvq5YjJj2GZ7Xcehn4EAUII@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537483`
Commit: [`a1b12c3a50114a72e3f95bdf1d3def94f3aafd3a`](https://github.com/NixOS/nixpkgs/commit/a1b12c3a50114a72e3f95bdf1d3def94f3aafd3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1b12c3a50114a72e3f95bdf1d3def94f3aafd3a..pull/537483/head))
Merge: [`895112434ea364e6d8ae35678f81ce456d9a6016`](https://github.com/NixOS/nixpkgs/commit/895112434ea364e6d8ae35678f81ce456d9a6016)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41141165452/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i43wx72yqc7h4gqq08k34snrxs6045bf-python3.13-conda-26.9.4-dist \
  /nix/store/dd3xwsw1zkg4c7r6b2yvy0445yfkrfav-python3.14-conda-libmamba-solver-26.10.0-dist \
  /nix/store/vdji1hzccmjqryvkrxlwl91sfx5w6dv9-python3.14-conda-26.9.4 \
  /nix/store/m2sprn7813ym3ddlyq92czsqydxrrdbl-python3.13-conda-libmamba-solver-26.10.0 \
  /nix/store/d9582aiqhg41zbkall6gp0fmrzg0sy5z-python3.13-conda-libmamba-solver-26.10.0-dist \
  /nix/store/md8dai8i8q6j8qn4xi3y4idxsx5ndfg6-python3.14-conda-26.9.4-dist \
  /nix/store/knywgr3ydg364jxn59iwjfnywsi57c7g-python3.13-conda-26.9.4 \
  /nix/store/ncnyqzg1xfgfnm6dvj538lnfa5g001v0-python3.14-conda-libmamba-solver-26.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2gcwcpsxnjjs74da06qvhy1h4nb9ma8-python3.13-conda-26.9.4-dist \
  /nix/store/lq5lw4qly0s76jyaw4cr3di2wxlp47qi-python3.14-conda-libmamba-solver-26.10.0-dist \
  /nix/store/h4a1gfvir2cwdvx5iyqns5nggp5jf3q5-python3.13-conda-libmamba-solver-26.10.0-dist \
  /nix/store/qnqszb2fnfjwmks6ikagk3lnc2wb64dk-python3.13-conda-26.9.4 \
  /nix/store/a50dfks7n1gijx6zla05pir1n6ca34bf-python3.14-conda-26.9.4 \
  /nix/store/q3yb8lifdxqkqsvqp1rbvdaxcvf6v2ls-python3.14-conda-26.9.4-dist \
  /nix/store/2nmrdxyggpgyfsilfscc311sba948mj5-python3.14-conda-libmamba-solver-26.10.0 \
  /nix/store/mm7jqpwpibjnah11l3p29qv78l5kl330-python3.13-conda-libmamba-solver-26.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpmll3mnn663cnsq7a7mq10g80kxgfyz-python3.13-conda-26.9.4-dist \
  /nix/store/0392yz4rw0y7d5ghzhxnj9nfgz4jafv6-python3.14-conda-libmamba-solver-26.10.0-dist \
  /nix/store/43srg682hild34psdvjsrkai9cf2fd37-python3.14-conda-26.9.4 \
  /nix/store/lcm723lmbbx5jb2qmyvk2l21qkc5mn70-python3.14-conda-26.9.4-dist \
  /nix/store/60px6wicxzmmphkalk7dp7178ypfgqdi-python3.13-conda-26.9.4 \
  /nix/store/mzj55dsk8qdk03sx0yicx73z4p5wqkss-python3.14-conda-libmamba-solver-26.10.0 \
  /nix/store/pvqssqbi2jyaljwrcvcv1dr6v0w1d6ik-python3.13-conda-libmamba-solver-26.10.0-dist \
  /nix/store/z6hy23h4fsiwc9znw9p2smbskdjdnl6q-python3.13-conda-libmamba-solver-26.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python313Packages.conda
- python314Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python313Packages.conda
- python314Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python314Packages.conda
- python314Packages.conda-libmamba-solver
