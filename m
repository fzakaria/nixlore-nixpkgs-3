From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-widget-tweaks: 1.5.1 -> 1.7.0
Date: Sun, 22 Nov 2026 19:56:05 +0000
Message-ID: <591809.c7084795798@nixpkgs.nixlore.dev>
In-Reply-To: <591809@nixpkgs.nixlore.dev>
References: <591809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591809#issuecomment-7084795798
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122195605.XWS6a9kR2BBDnHhSHrQC19YnP9a6837g0Tcl9Kdj6-s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591809`
Commit: [`5bfb0ca663704cfe780ca5c2552a47694752289e`](https://github.com/NixOS/nixpkgs/commit/5bfb0ca663704cfe780ca5c2552a47694752289e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bfb0ca663704cfe780ca5c2552a47694752289e..pull/591809/head))
Merge: [`40e0d6cc105e3a0605d88d37f633e3be0864aede`](https://github.com/NixOS/nixpkgs/commit/40e0d6cc105e3a0605d88d37f633e3be0864aede)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063140817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/arlchnld2npbbza4r8658bva67pym66a-python3.14-django-widget-tweaks-1.6.0-dist \
  /nix/store/5c20kzzvx9jqznj0pq5hl92xhgzf13mf-python3.13-django-widget-tweaks-1.6.0 \
  /nix/store/y611fj20phpgvj52rz8q2jgywnkp72aj-python3.14-django-widget-tweaks-1.6.0 \
  /nix/store/4dmx7cv4myk8jvpyn0nspqxw9al1w3gz-python3.13-django-widget-tweaks-1.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x816mlqg2f7qbmh0qazgna2kdvqi4slx-python3.13-django-widget-tweaks-1.6.0-dist \
  /nix/store/qflj2cwsqvpc9d067209iyfs6fgwajyg-python3.13-django-widget-tweaks-1.6.0 \
  /nix/store/lrxhkbw2gl8gyxjqilj0npx34vq62l35-python3.14-django-widget-tweaks-1.6.0 \
  /nix/store/9g58m21jiwphkl7df0najkvi37xzcmyy-python3.14-django-widget-tweaks-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gy413pn9jzf02zjpdxfqqgpx18l04cir-python3.14-django-widget-tweaks-1.6.0-dist \
  /nix/store/9x8m2aak9q5jm9ms9yn2z8jbd49zvwl7-python3.14-django-widget-tweaks-1.6.0 \
  /nix/store/n4msv1nwagvqqqpg900j7q0y2g5szsqx-python3.13-django-widget-tweaks-1.6.0 \
  /nix/store/h69l9mh725yll776g8bwgy3w7mb75sra-python3.13-django-widget-tweaks-1.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-widget-tweaks
- python313Packages.django-widget-tweaks

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.django-widget-tweaks
- python313Packages.django-widget-tweaks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-widget-tweaks
- python314Packages.django-widget-tweaks
