From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: 7.2.4 -> 7.4.0
Date: Fri, 23 Oct 2026 11:42:33 +0000
Message-ID: <552710.c6364074283@nixpkgs.nixlore.dev>
In-Reply-To: <552710@nixpkgs.nixlore.dev>
References: <552710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552710#issuecomment-6364074283
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023114233.YVb_WQ3qDoEjcO8V9TnvCjqJtBf6Rli19al2V_u2dpM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552710`
Commit: [`589f2a126689077955ed0df1d727517b5e292a2b`](https://github.com/NixOS/nixpkgs/commit/589f2a126689077955ed0df1d727517b5e292a2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/589f2a126689077955ed0df1d727517b5e292a2b..pull/552710/head))
Merge: [`34fff43ca178eac525736cd47787767ba2369b5f`](https://github.com/NixOS/nixpkgs/commit/34fff43ca178eac525736cd47787767ba2369b5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39946043337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3p2ah78hzv5v126jaihhqbbwjrlqwrs3-dbgate-7.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gca8v57wm9yf36giai8d4hh6kzrragy-dbgate-7.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r211sv5xqdim2arkilc11m3yqvimlvbk-dbgate-7.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dbgate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dbgate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dbgate
