From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeswiki: 4.6.7 -> 4.8.1
Date: Wed, 04 Nov 2026 20:42:31 +0000
Message-ID: <568720.c6641617572@nixpkgs.nixlore.dev>
In-Reply-To: <568720@nixpkgs.nixlore.dev>
References: <568720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568720#issuecomment-6641617572
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104204231.ubpxCJsHel8QrUj7zJs9kTGy7gnNxodzZMblimYvFZ4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568720 --eval local`
Commit: [`11dcc0b22ff71697b4669f4e9dbb9c4bbf92ebb6`](https://github.com/NixOS/nixpkgs/commit/11dcc0b22ff71697b4669f4e9dbb9c4bbf92ebb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11dcc0b22ff71697b4669f4e9dbb9c4bbf92ebb6..pull/568720/head))
Merge: [`a3fcc030d9b5a5ae40ea180f78ec5d9c1d8e2334`](https://github.com/NixOS/nixpkgs/commit/a3fcc030d9b5a5ae40ea180f78ec5d9c1d8e2334)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41905879357/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rrv133yb4w43ps5pldgvarpg9wagffi-yeswiki-4.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sk49fqlijw8waz5n70yqqmink662yy8i-yeswiki-4.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abfak7y9hkgzj77wr7pjfyiixacax4j5-yeswiki-4.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yeswiki

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yeswiki
