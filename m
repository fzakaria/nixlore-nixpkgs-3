From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kine: 0.16.3 -> 0.18.0
Date: Sun, 25 Oct 2026 05:41:09 +0000
Message-ID: <552808.c6394019599@nixpkgs.nixlore.dev>
In-Reply-To: <552808@nixpkgs.nixlore.dev>
References: <552808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552808#issuecomment-6394019599
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025054109.RJHa8FknIp0orGP72Ol1iSB5bVH8jkN2gMzO-9ncRw0@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552808`
Commit: [`838b1077461c969fe9507c7828c8fdadbb7aafa5`](https://github.com/NixOS/nixpkgs/commit/838b1077461c969fe9507c7828c8fdadbb7aafa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/838b1077461c969fe9507c7828c8fdadbb7aafa5..pull/552808/head))
Merge: [`111c02ab5f62cc0fc9ff189df3c1403e9af9da1e`](https://github.com/NixOS/nixpkgs/commit/111c02ab5f62cc0fc9ff189df3c1403e9af9da1e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40165768349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jnkfnaxr0ipr0r499dsh9fs3i57hp3a-kine-0.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xnql72ps2vzkazra6wwzbcbr7b64j18a-kine-0.17.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kine

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kine
