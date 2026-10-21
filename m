From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flintlock: 0.15.2 -> 0.18.0
Date: Wed, 21 Oct 2026 09:35:31 +0000
Message-ID: <570075.c6312785164@nixpkgs.nixlore.dev>
In-Reply-To: <570075@nixpkgs.nixlore.dev>
References: <570075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570075#issuecomment-6312785164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021093531.WbaiL_UZCMit32fmREL6q-oWtGIcKqkdKHZQYuEI9EM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570075`
Commit: [`c9cd5bc89aca5a5116eb1cf9e45d2c7b5d79412c`](https://github.com/NixOS/nixpkgs/commit/c9cd5bc89aca5a5116eb1cf9e45d2c7b5d79412c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9cd5bc89aca5a5116eb1cf9e45d2c7b5d79412c..pull/570075/head))
Merge: [`c3be93b4a6b8286501291d21b223434d39eb1821`](https://github.com/NixOS/nixpkgs/commit/c3be93b4a6b8286501291d21b223434d39eb1821)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39577165859/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wdw7r5vsshsmvn905iyl45682s5fl17q-flintlock-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpnlksik6y5rylacbfb1mjpybia0ip4q-flintlock-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flintlock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flintlock

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
