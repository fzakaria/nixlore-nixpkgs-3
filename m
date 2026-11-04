From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 5.1.5 -> 5.2.9
Date: Wed, 04 Nov 2026 08:19:03 +0000
Message-ID: <568298.c6626098111@nixpkgs.nixlore.dev>
In-Reply-To: <568298@nixpkgs.nixlore.dev>
References: <568298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568298#issuecomment-6626098111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104081903.hoeTzH9P5vDrBrIrYdmXwIrFMKBv62McSPKLU1mFGso@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 568298`
Commit: [`9283933fb701ce31889f7a98a8aab095646f249b`](https://github.com/NixOS/nixpkgs/commit/9283933fb701ce31889f7a98a8aab095646f249b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9283933fb701ce31889f7a98a8aab095646f249b..pull/568298/head))
Merge: [`e579f21ff08cdeae9fdf58abd4549124e7feeb3e`](https://github.com/NixOS/nixpkgs/commit/e579f21ff08cdeae9fdf58abd4549124e7feeb3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797926299/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r06qfx353m14wwnx2p8xfwnn0h2zsnxx-micronaut-5.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijya8nmjrk281lzrq2xp2x7w6w0ibwg0-micronaut-5.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sm1xpn8mwac6kvr735wvwnmp5panzz83-micronaut-5.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- micronaut
