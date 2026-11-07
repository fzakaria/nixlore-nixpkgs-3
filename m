From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particle-cli: 3.45.0 -> 3.52.6
Date: Sat, 07 Nov 2026 07:31:57 +0000
Message-ID: <483307.c6703951530@nixpkgs.nixlore.dev>
In-Reply-To: <483307@nixpkgs.nixlore.dev>
References: <483307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483307#issuecomment-6703951530
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107073157.JVuHii-3QqKFkRlxerAo4284aY_jmMTfayZPCuNxk5o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 483307`
Commit: [`e50ca883971056a4face62c1d994693d859ae6f4`](https://github.com/NixOS/nixpkgs/commit/e50ca883971056a4face62c1d994693d859ae6f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e50ca883971056a4face62c1d994693d859ae6f4..pull/483307/head))
Merge: [`09809c7db6a7ecb9d83983d7e1781aa8c3635e8d`](https://github.com/NixOS/nixpkgs/commit/09809c7db6a7ecb9d83983d7e1781aa8c3635e8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351445932/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw9pfwl5dpxljd456rgan7gvr5yr6i5v-particle-cli-3.52.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hyp3wq5kb6id2w7dm9i43kwmi0n4w123-particle-cli-3.52.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- particle-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- particle-cli
