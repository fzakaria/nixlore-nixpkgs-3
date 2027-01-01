From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flrig: 2.0.12 -> 2.1.00
Date: Fri, 01 Jan 2027 23:29:26 +0000
Message-ID: <610322.c8293592916@nixpkgs.nixlore.dev>
In-Reply-To: <610322@nixpkgs.nixlore.dev>
References: <610322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610322#issuecomment-8293592916
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 610322`
Commit: [`f556f4c14bed9dc0d6a55657070a756d60d8632d`](https://github.com/NixOS/nixpkgs/commit/f556f4c14bed9dc0d6a55657070a756d60d8632d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f556f4c14bed9dc0d6a55657070a756d60d8632d..pull/610322/head))
Merge: [`0bbfcfac4faf1682cd75599ccb511a06c44d73ef`](https://github.com/NixOS/nixpkgs/commit/0bbfcfac4faf1682cd75599ccb511a06c44d73ef)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/53215459343/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/2ww8hxbb7fyfghanycs2nja87b5k9ks5-flrig-2.1.00 \
  /nix/store/34ixr0gs7caqsmpim09f41gxghv4fxxx-ardopc-20210828
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/ms3p5i36ydl23y2pnj3zrgx7azswp2xz-flrig-2.1.00 \
  /nix/store/ykp6lly0b3gqlz3vm1i8cxjqcg6qlwg7-ardopc-20210828
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- flrig
- ardopc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- flrig
- ardopc

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
