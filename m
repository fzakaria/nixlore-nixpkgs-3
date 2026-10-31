From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus: 6.1.0 -> 7.0.0
Date: Sat, 31 Oct 2026 14:53:26 +0000
Message-ID: <464942.c6544986048@nixpkgs.nixlore.dev>
In-Reply-To: <464942@nixpkgs.nixlore.dev>
References: <464942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464942#issuecomment-6544986048
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031145326.CERcjmS70ysRUN9vGu4Z3kz0hJmzfL_6GcijzXfjoHs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 464942`
Commit: [`193458d99cb75c511dafbe387ba5018b3f2ddcca`](https://github.com/NixOS/nixpkgs/commit/193458d99cb75c511dafbe387ba5018b3f2ddcca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/193458d99cb75c511dafbe387ba5018b3f2ddcca..pull/464942/head))
Merge: [`e262557740fecda39e089834386c717ba3675888`](https://github.com/NixOS/nixpkgs/commit/e262557740fecda39e089834386c717ba3675888)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41211909636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/77dfc4ch3ynac0qzdsggbkfk94h7i1ff-xeus-6.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r15chigx560ghslmvk5vlm25j7zbn80v-xeus-6.0.6
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-zmq

  :white_check_mark: 1 package built:

- xeus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xeus-zmq

  :white_check_mark: 1 package built:

- xeus

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- xeus
- xeus-zmq
