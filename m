From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dashbeam: init at 0.7.2
Date: Wed, 21 Oct 2026 11:13:46 +0000
Message-ID: <576756.c6314539943@nixpkgs.nixlore.dev>
In-Reply-To: <576756@nixpkgs.nixlore.dev>
References: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756#issuecomment-6314539943
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021111346.GgJ-8qY34BUK6mAHmdyzclCxVcuwr4Ppc2gTCajgW5M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576756`
Commit: [`9f7385c5262fff0cb17d55ab87feec58058a0da3`](https://github.com/NixOS/nixpkgs/commit/9f7385c5262fff0cb17d55ab87feec58058a0da3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f7385c5262fff0cb17d55ab87feec58058a0da3..pull/576756/head))
Merge: [`e4eced0012afe6cf9319df14362402ed6cadff17`](https://github.com/NixOS/nixpkgs/commit/e4eced0012afe6cf9319df14362402ed6cadff17)

Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/39587502603/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/8r95khhw7rcf1jp0p5wkq7sl01rmzlqk-dashbeam-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/zbdsqv561yrgajl1w08rv5f3xgffsav2-dashbeam-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dashbeam

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dashbeam
