From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-combined: 0.85.2 -> 0.86.0
Date: Wed, 11 Nov 2026 11:55:09 +0000
Message-ID: <586160.c6795121003@nixpkgs.nixlore.dev>
In-Reply-To: <586160@nixpkgs.nixlore.dev>
References: <586160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586160#issuecomment-6795121003
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111115509.otNIStohsl89O4aTxfg09YPCsYp1nk96DNXmPehy5Js@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586160`
Commit: [`5508b0b54095b6b7ef8dea01b463ba7607c1f25f`](https://github.com/NixOS/nixpkgs/commit/5508b0b54095b6b7ef8dea01b463ba7607c1f25f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5508b0b54095b6b7ef8dea01b463ba7607c1f25f..pull/586160/head))
Merge: [`c769172174037b6de5df866f7812ab83b808923a`](https://github.com/NixOS/nixpkgs/commit/c769172174037b6de5df866f7812ab83b808923a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013240472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rmwdp8c7vcsw9qy03pppq17dzl4n0sma-netbird-signal-0.82.1 \
  /nix/store/qb77jn68w1bzfr7lvb32v7jcv45wi30c-netbird-combined-0.82.1 \
  /nix/store/s5xpc67cijys82gqzpck7rf2dg81mn8p-netbird-management-0.82.1 \
  /nix/store/njv5bqd8xy1chjijg0n6p85bg25y51xm-netbird-relay-0.82.1 \
  /nix/store/14ji5a837qz3xciqwagcr31gcd0g0q2k-netbird-proxy-0.82.1 \
  /nix/store/vpqkmqj1pnzc525m3pawsmkqg8sx4nrp-netbird-upload-0.82.1 \
  /nix/store/hz4fg1h2bkvh2fffdvbp67ags7vc0009-netbird-ui-0.82.1 \
  /nix/store/64hfqq8yfkyg0ndrllg63nwpy7imkwh6-netbird-client-0.82.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yb0s1248yn1qcf62hkqbcs1hvibm7ccw-netbird-ui-0.82.1 \
  /nix/store/msm133sw45z2wvywrwiy02qynhp1q8g0-netbird-combined-0.82.1 \
  /nix/store/iil2i11j9785sjm3nc4a4vfz1vkbka20-netbird-upload-0.82.1 \
  /nix/store/smkl4dxaqdxwwyylh7gyp90sk4b2dvs9-netbird-client-0.82.1 \
  /nix/store/f5q5pds8rwids2nax6dmfpd4bj3cnvx9-netbird-management-0.82.1 \
  /nix/store/kchjy01b7h3yqj73z2xvdhf8igxn8hv6-netbird-proxy-0.82.1 \
  /nix/store/r9zy38rgh9r61b2ijcw1yy7wzkdyylms-netbird-signal-0.82.1 \
  /nix/store/h8h042fp5h04v41xsjlx9jm7p5sypzzr-netbird-relay-0.82.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsspz0q7ki80kzlyl4c0zrkk85b7qq69-netbird-management-0.82.1 \
  /nix/store/fxl2swg3w65mzyirqdql0z3byvlkpzmd-netbird-client-0.82.1 \
  /nix/store/n1rprxxl0g0czmk6lifpxlwffvjv3vmd-netbird-upload-0.82.1 \
  /nix/store/1q0bfs30r3fr62ljrls3v7jqqg5zxchy-netbird-proxy-0.82.1 \
  /nix/store/5klz7b64w7bfzh2kx3v7lcbhhrsyld2s-netbird-relay-0.82.1 \
  /nix/store/pq0h4xbd9065y03a0s7i45g6l86kxpdp-netbird-signal-0.82.1 \
  /nix/store/3lnkpcfh1mwz0zqby0acja1hk0w492wd-netbird-combined-0.82.1
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- netbird-combined
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird
- netbird-upload
- netbird-management
- netbird-ui

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-combined
- netbird-upload
- netbird
- netbird-ui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- netbird
- netbird-combined
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-upload
