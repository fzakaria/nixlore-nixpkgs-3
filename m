From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inscriptis: 2.7.1 -> 2.9.0
Date: Sun, 25 Oct 2026 12:44:30 +0000
Message-ID: <534675.c6397796967@nixpkgs.nixlore.dev>
In-Reply-To: <534675@nixpkgs.nixlore.dev>
References: <534675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534675#issuecomment-6397796967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025124430.tfpi6S7uYwY48XyvTD3DsDxpkDVhYvI9dAzVRHkjMBs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 534675`
Commit: [`ae6cb3211453f4b5e6d7bfc2e9c28a841072db23`](https://github.com/NixOS/nixpkgs/commit/ae6cb3211453f4b5e6d7bfc2e9c28a841072db23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae6cb3211453f4b5e6d7bfc2e9c28a841072db23..pull/534675/head))
Merge: [`4b4a9696f649d46d2b6eb29e031f11b05d24d263`](https://github.com/NixOS/nixpkgs/commit/4b4a9696f649d46d2b6eb29e031f11b05d24d263)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40193824884/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzaibag94zdmz7w4laivks2xdrf0n9b6-python3.13-inscriptis-2.7.5 \
  /nix/store/qxm7r69544kbj0c5agich7za6g9zy3ch-changedetection-io-0.53.6 \
  /nix/store/chp7a0pfh8awzh0v5ya488wp61m2cfyl-python3.14-inscriptis-2.7.5-dist \
  /nix/store/iy47nnxsi0mpj2arc7hzyys49grbvq4z-changedetection-io-0.53.6-dist \
  /nix/store/8nzhb6kx67ckc8xprd97av9sib4y64m3-python3.13-inscriptis-2.7.5-dist \
  /nix/store/iccijha6szlppdyij5milnv2wviqfw0p-python3.14-inscriptis-2.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mkv7lx0dj9a4nb8dwvyy3zmlp8hipky-python3.14-inscriptis-2.7.5-dist \
  /nix/store/vbg9gx069vxp608vfyvchdwq0m6z8dfv-changedetection-io-0.53.6 \
  /nix/store/6ja54niaqi71kw4jc2i8jjq1a0bsz314-changedetection-io-0.53.6-dist \
  /nix/store/4zkswfhgzy32flnjkr816rl2ypmzrx5r-python3.13-inscriptis-2.7.5 \
  /nix/store/nl3vwbrhb7brh9bjpympff38vzifl27w-python3.14-inscriptis-2.7.5 \
  /nix/store/lc3ynlz3zc70hqacr1zi8rybb352bm54-python3.13-inscriptis-2.7.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9knivl3griac7cxflhvcq792b57kb002-python3.14-inscriptis-2.7.5 \
  /nix/store/j41khd011n25wf1li68797y29369ksgq-changedetection-io-0.53.6 \
  /nix/store/z9i69wanihra4zkmvzac8qn90qpqlirl-python3.13-inscriptis-2.7.5-dist \
  /nix/store/jzyd6930gbsfygfqrjb6ih434h18hv15-python3.13-inscriptis-2.7.5 \
  /nix/store/9bxm79pp4ix6syfdy2cwmz8m23dsjzmc-python3.14-inscriptis-2.7.5-dist \
  /nix/store/b0ksqw724qiryqj31l5d0bf3dxmjdys4-changedetection-io-0.53.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.inscriptis
- python314Packages.inscriptis
- changedetection-io

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.inscriptis
- python313Packages.inscriptis
- changedetection-io

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- changedetection-io
- python313Packages.inscriptis
- python314Packages.inscriptis
