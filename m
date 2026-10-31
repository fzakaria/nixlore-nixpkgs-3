From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inscriptis: 2.7.1 -> 2.9.0
Date: Sat, 31 Oct 2026 00:21:26 +0000
Message-ID: <534675.c6536410003@nixpkgs.nixlore.dev>
In-Reply-To: <534675@nixpkgs.nixlore.dev>
References: <534675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534675#issuecomment-6536410003
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031002126.TcE1fDu4a84K_1LYWIMlBBzghwg85z-XtuojTlcEWGM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 534675`
Commit: [`5f38889f0c9e55018ef1359a115089dcbfc8b0e3`](https://github.com/NixOS/nixpkgs/commit/5f38889f0c9e55018ef1359a115089dcbfc8b0e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f38889f0c9e55018ef1359a115089dcbfc8b0e3..pull/534675/head))
Merge: [`55a41f765088bd4bed45965bf4ce10ded7c1eb92`](https://github.com/NixOS/nixpkgs/commit/55a41f765088bd4bed45965bf4ce10ded7c1eb92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41146835144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k708bsdljni39lyjmnm0cc33fj7b38v-python3.13-inscriptis-2.7.6-dist \
  /nix/store/1vh23jfwghy9ci815kzk8bqfc6lb0shd-changedetection-io-0.53.6-dist \
  /nix/store/125i3fp7i9vm3fw8li92rb9hf32vjiki-python3.14-inscriptis-2.7.6-dist \
  /nix/store/62lxz8alfvski0wad3lrnynjwqdblr7s-python3.13-inscriptis-2.7.6 \
  /nix/store/73iqh3gzz4vjd5n643l3pbv5nj90jp6l-python3.14-inscriptis-2.7.6 \
  /nix/store/qlmdk1hqczl73qjhv2b11nkjxich87ng-changedetection-io-0.53.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25ai59q0vm2g8dgh6p4cwfcmg67177cf-changedetection-io-0.53.6-dist \
  /nix/store/dmyfv73cwb6qxc7g2ka45wfa78r5jn5z-changedetection-io-0.53.6 \
  /nix/store/cfc3l13wqckad9caslaavpqdf4q0b87r-python3.13-inscriptis-2.7.6-dist \
  /nix/store/4njhsnqq75jmk34idgnmns4iiwglyp1q-python3.14-inscriptis-2.7.6 \
  /nix/store/ggnbjhxjk5n69kp2g77hi1lx3xgr04v8-python3.14-inscriptis-2.7.6-dist \
  /nix/store/0bcmfk98189r2k67nixy6rxdsv3i96pq-python3.13-inscriptis-2.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcnf3gp3pmpaa982ajp89fyp6asdcisw-python3.14-inscriptis-2.7.6 \
  /nix/store/ai7f5wp757ni6ckz3ypcknjm9blrmxxc-changedetection-io-0.53.6 \
  /nix/store/n5kpkmksa7fd6dam25hpx7g3wxwdw45g-python3.13-inscriptis-2.7.6-dist \
  /nix/store/kimhcp4753bwgxww5a2iik02a1jyh9fy-python3.13-inscriptis-2.7.6 \
  /nix/store/jpckdqnyi0a9bi16hvkb3iszi5pxdpkw-python3.14-inscriptis-2.7.6-dist \
  /nix/store/33by3a615k6bgq9r27b4r2s8nhdb922x-changedetection-io-0.53.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.inscriptis
- python313Packages.inscriptis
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
