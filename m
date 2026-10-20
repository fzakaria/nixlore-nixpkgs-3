From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdown: 6.5.2 -> 7.0.0
Date: Tue, 20 Oct 2026 03:45:10 +0000
Message-ID: <575181.c6282845644@nixpkgs.nixlore.dev>
In-Reply-To: <575181@nixpkgs.nixlore.dev>
References: <575181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575181#issuecomment-6282845644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020034510.jd0phwZvbSHwVFPxlkgaySAl8yteQBFG9O-CTrko8HM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575181`
Commit: [`5df11142432f5f8a6f72e521eb490e39424a2adc`](https://github.com/NixOS/nixpkgs/commit/5df11142432f5f8a6f72e521eb490e39424a2adc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5df11142432f5f8a6f72e521eb490e39424a2adc..pull/575181/head))
Merge: [`1518fb308f373279be8948639647934a3fdfbef7`](https://github.com/NixOS/nixpkgs/commit/1518fb308f373279be8948639647934a3fdfbef7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39356876899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9l3f2i5ilyrpn6j41a8hmgzcy8l3dks1-python3.13-gdown-6.4.2-dist \
  /nix/store/7qv6dpn61b6ms43vagsbyvxliw5ylh8f-python3.13-deepface-0.0.100-dist \
  /nix/store/bjcvlm3mmad3ad5821qgfdbr33w3kihk-python3.13-deepface-0.0.100 \
  /nix/store/4gbc0lv80bbwf8wbyrxz5ciiy0sglv6i-python3.13-retina-face-0.0.17-dist \
  /nix/store/hnk1f851iiyi7p22hdmhrfw76rli87n8-python3.13-retina-face-0.0.17 \
  /nix/store/wmbj9rsd0vb09pb4lbccr47v9ixqjmwb-python3.14-gdown-6.4.2-dist \
  /nix/store/sv725mi13hdymhwcci8xkjhjrbkicjgb-python3.14-gdown-6.4.2 \
  /nix/store/rhkb0ic0lkmrpnbciwqfw3sk06fslncg-python3.14-gdown-6.4.2-dist \
  /nix/store/f6i6a5m23sb07kj99siiad110m58hqgq-python3.14-gdown-6.4.2 \
  /nix/store/ar9x6kx9irb8hny3rjm0h6cbh41c5azq-python3.13-gdown-6.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6lmwf2ywnmkhlg8q9436yagki0sfrsw9-python3.14-gdown-6.4.2-dist \
  /nix/store/w7jw9b77qy4p0a1v4gmhxc4yl6lw4nyn-python3.13-deepface-0.0.100 \
  /nix/store/4djhfl6c27sjhf9sl5ksrqzz0imrs0kd-python3.13-retina-face-0.0.17 \
  /nix/store/1yxhha557005l5iwjq2ggx2437k690dl-python3.14-gdown-6.4.2 \
  /nix/store/jqqp5cj9qlcd0akzc4ngjqgfw73rncpq-python3.13-gdown-6.4.2-dist \
  /nix/store/kgxrqsab5g3292nq1aabj1adm9ky3442-python3.13-deepface-0.0.100-dist \
  /nix/store/4l552hryb6icfzi80bff40m96x5a891k-python3.13-gdown-6.4.2 \
  /nix/store/fncivnvf20wn2pzwjr3whdh3bf453w77-python3.14-gdown-6.4.2-dist \
  /nix/store/ag6frap85xdsixysrkv8cc9kalb6vmay-python3.14-gdown-6.4.2 \
  /nix/store/cn39ln3mchv18m74sp7611saqn7wqvf5-python3.13-retina-face-0.0.17-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mjviser
- python313Packages.viser
- python314Packages.viser
- python314Packages.mjviser

  :white_check_mark: 5 packages built:

- gdown
- python313Packages.gdown
- python314Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mjviser
- python313Packages.viser
- python314Packages.viser
- python314Packages.mjviser

  :white_check_mark: 5 packages built:

- gdown
- python313Packages.gdown
- python313Packages.retina-face
- python313Packages.deepface
- python314Packages.gdown

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- gdown
- python313Packages.gdown
- python313Packages.viser
- python314Packages.gdown
- python314Packages.viser
