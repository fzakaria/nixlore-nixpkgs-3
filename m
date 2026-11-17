From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykodi: 0.5.0 -> 0.8.0
Date: Tue, 17 Nov 2026 06:55:39 +0000
Message-ID: <588457.c6941089313@nixpkgs.nixlore.dev>
In-Reply-To: <588457@nixpkgs.nixlore.dev>
References: <588457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588457#issuecomment-6941089313
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117065539.d-BI-gvfDHjD8A7IKn_2rZwxMYPplf19sycJEmGNnDk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588457`
Commit: [`0e8cb1dc4660eeec1792b83b874b8e0aba9e1731`](https://github.com/NixOS/nixpkgs/commit/0e8cb1dc4660eeec1792b83b874b8e0aba9e1731) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e8cb1dc4660eeec1792b83b874b8e0aba9e1731..pull/588457/head))
Merge: [`b7aaf4a983487690686e42574a96c7dc5f4bff46`](https://github.com/NixOS/nixpkgs/commit/b7aaf4a983487690686e42574a96c7dc5f4bff46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44012350530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vpxwqg3xfr6azcwydvgn6mkh3z5cdn6-python3.13-pykodi-0.3.0-dist \
  /nix/store/imc2yj9fw48x8nk0v7q5xk7029kmk9pc-python3.13-pykodi-0.3.0 \
  /nix/store/zj83k6s34lw79icgkxc72ynb8q9mlzvj-python3.14-pykodi-0.3.0-dist \
  /nix/store/k7m3h1al4lryzw8h31n3irs6zjxbn2g7-python3.14-pykodi-0.3.0 \
  /nix/store/xnlvppgm4ik9xs58h700ahjqfb0x01r3-homeassistant-test-kodi-2026.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dr1w7mx2s2dr5i3jx5znblqpjw4asa6h-python3.13-pykodi-0.3.0-dist \
  /nix/store/hgkpi37q0kr4m1v4an1zzl9vyjy41lh1-python3.14-pykodi-0.3.0-dist \
  /nix/store/blhzparji2w52m3g5qfhf8hr2z1ab68s-python3.14-pykodi-0.3.0 \
  /nix/store/5ck2vlk3jak4rmid19h9r2vbkfyr14df-python3.13-pykodi-0.3.0 \
  /nix/store/pk24n8arqk0c9p9kbb14q54wrb2db231-homeassistant-test-kodi-2026.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzqasyjj2zwig4aap2inbyqr16j7qji9-python3.14-pykodi-0.3.0-dist \
  /nix/store/hjnbgirlaf0q140lfgxgg3v8v30xv4an-python3.13-pykodi-0.3.0 \
  /nix/store/8b0syj49h2g4nf8gm88y4c8ls6d1xian-python3.13-pykodi-0.3.0-dist \
  /nix/store/g3l58h6dyl64cl978mazss1ix2samp11-python3.14-pykodi-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pykodi
- python314Packages.pykodi
- tests.home-assistant-components.kodi

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pykodi
- python314Packages.pykodi
- tests.home-assistant-components.kodi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pykodi
- python314Packages.pykodi
