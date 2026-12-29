From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass-mac: 6.12.7.2787 -> 6.14.0.2915
Date: Tue, 29 Dec 2026 06:24:01 +0000
Message-ID: <608814.c8176646877@nixpkgs.nixlore.dev>
In-Reply-To: <608814@nixpkgs.nixlore.dev>
References: <608814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608814#issuecomment-8176646877
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608814`
Commit: [`10ecefe324e8f61fc5ec66659aab15890ec7c00c`](https://github.com/NixOS/nixpkgs/commit/10ecefe324e8f61fc5ec66659aab15890ec7c00c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10ecefe324e8f61fc5ec66659aab15890ec7c00c..pull/608814/head))
Merge: [`f546a722a4d842eb6d062eab107a6beb3a0d504b`](https://github.com/NixOS/nixpkgs/commit/f546a722a4d842eb6d062eab107a6beb3a0d504b)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/52458684625/attempts/3

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/silmlmra4qjy1vb8fpy4j8m2jhbi2jh6-enpass-mac-6.14.0.2915
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- enpass-mac
