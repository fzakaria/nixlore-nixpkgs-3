From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.21 -> 2026.24.2
Date: Sat, 21 Nov 2026 01:31:28 +0000
Message-ID: <590056.c7055174037@nixpkgs.nixlore.dev>
In-Reply-To: <590056@nixpkgs.nixlore.dev>
References: <590056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590056#issuecomment-7055174037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121013128.0y1iiG2epxqZTdLUXYarK_z3OCUmtcVMD3bp1JnseCg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590056`
Commit: [`05d84d4e7224087f622ebbe024285162ee9c08dc`](https://github.com/NixOS/nixpkgs/commit/05d84d4e7224087f622ebbe024285162ee9c08dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05d84d4e7224087f622ebbe024285162ee9c08dc..pull/590056/head))
Merge: [`4ca0ec72ffa2dd19c7d8eb9821344a8284f9bd96`](https://github.com/NixOS/nixpkgs/commit/4ca0ec72ffa2dd19c7d8eb9821344a8284f9bd96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44846695360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jn7vw9zqdxp51r2z4npnms71sscpwv8i-shader-slang-2026.22-debug \
  /nix/store/7jqrs4yn666ywnw2dd77sbsz9skq8zd5-shader-slang-2026.22-doc \
  /nix/store/k1jlihl94zvpd41596jhv2l2ci1033wk-kitty-0.51.0-shell_integration \
  /nix/store/01b3id7ycc72hm0bnh65i62brvaj4573-shader-slang-2026.22 \
  /nix/store/qg8zl37c3rh040mysng2l1xl16zjgihr-kitty-0.51.0-kitten \
  /nix/store/sm49k8a8mw1a8dynzvsmlq76mx1s1plx-kitty-0.51.0 \
  /nix/store/g4idvf6kdikpjzcnlk6yg5404wcisc0q-shader-slang-2026.22-dev \
  /nix/store/d70mmkacrx76jkk9kgvincqakwbam885-kitty-0.51.0-terminfo
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4i77fp8jr6b98lfa0mgmw9jz28g0snjq-shader-slang-2026.22-debug \
  /nix/store/hysyrj127g2fiamh33xmh34zg9sn87ig-kitty-0.51.0-kitten \
  /nix/store/3k16hczi4h2wrhba9crjx200rjgccwm1-shader-slang-2026.22-doc \
  /nix/store/gm8q4kwdij9wq6j000jra6bwgdkjjsja-shader-slang-2026.22-dev \
  /nix/store/i107c8f96jli9yr13701njkw2fvi5n74-kitty-0.51.0 \
  /nix/store/a9nlj76464xb5977van2wc2ji35483bp-kitty-0.51.0-shell_integration \
  /nix/store/l4cx4yjwl31l4964jn510mqa0v251r87-kitty-0.51.0-terminfo \
  /nix/store/x89fyzz6977xkpfhnpxnmsigpqifz0jm-shader-slang-2026.22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhbq23q4r7h6h3ccfqz2wb90s772in5h-kitty-0.51.0 \
  /nix/store/mnrgbzdgnxkgjxjiq94lw3443n1vmqx9-kitty-0.51.0-shell_integration \
  /nix/store/hbgfpvxva6ygh2dwb02znqavw5a821sj-kitty-0.51.0-terminfo \
  /nix/store/gqqg26mnksd9b1ljzgszhn8nm6x1j4da-kitty-0.51.0-kitten \
  /nix/store/m5h2zmdq8hlc0jny4lk49cxp62xp51vn-shader-slang-2026.22 \
  /nix/store/g3yvlk6qy3mxay8q8qabv5r75z8kj87q-shader-slang-2026.22-doc \
  /nix/store/shb5b5w876n950i0iij0j29rbsw16iq0-shader-slang-2026.22-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- shader-slang
- kitty

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- shader-slang
- kitty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- kitty
- shader-slang
