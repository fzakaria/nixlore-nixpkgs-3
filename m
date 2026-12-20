From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.13.4 -> 0.14.1
Date: Sun, 20 Dec 2026 21:18:20 +0000
Message-ID: <604020.c7894742357@nixpkgs.nixlore.dev>
In-Reply-To: <604020@nixpkgs.nixlore.dev>
References: <604020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604020#issuecomment-7894742357
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`70252cf`](https://github.com/Defelo/nixpkgs-review-gha/commit/70252cf3fdb7c0ac485577b7a7787bde729393f7))

Command: `nixpkgs-review pr 604020`
Commit: [`172b6b2f0ba0b25fbe5d908e4b29371569d4c388`](https://github.com/NixOS/nixpkgs/commit/172b6b2f0ba0b25fbe5d908e4b29371569d4c388) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/172b6b2f0ba0b25fbe5d908e4b29371569d4c388..pull/604020/head))
Merge: [`cdef6b7ef662d8fc5982ac37fb44fc1c05f2fd92`](https://github.com/NixOS/nixpkgs/commit/cdef6b7ef662d8fc5982ac37fb44fc1c05f2fd92)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/50679724478/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zfahvm343hrvh6rrlp5p8qjnqs5incp3-python3.13-pydantic-monty-runtime-1.7.0 \
  /nix/store/cll59ffgm7kw78q9z4i3sbwblj4pi7cf-python3.14-pydantic-monty-1.7.0 \
  /nix/store/c4hjdgyqypfsjqdy7rd3157qgj291imj-python3.14-pydantic-monty-client-1.7.0 \
  /nix/store/dsn1h0c0svyj5m8v6bc1n9i9gyhzgbvk-python3.14-pydantic-monty-runtime-1.7.0 \
  /nix/store/n2mynh3vx3dn5zb36rpndn2r3j3k0y09-python3.13-pydantic-monty-client-1.7.0-dist \
  /nix/store/jpwmjw9b85pcmg9fffy94n6s2gqqs4bq-python3.14-pydantic-monty-client-1.7.0-dist \
  /nix/store/7gm9kk618amnyjrmzns76a1vj6dmnimy-python3.13-pydantic-monty-1.7.0 \
  /nix/store/m8vv54v3k1i08k008jc38svl2kl152ra-python3.13-pydantic-monty-1.7.0-dist \
  /nix/store/gm66vkgzzaki7ahwj9z6ihclaq236x74-python3.13-pydantic-monty-client-1.7.0 \
  /nix/store/3w87zcfv26y4nnyp14r8rqk2cw5lf6z2-python3.13-pydantic-monty-runtime-1.7.0-dist \
  /nix/store/y20d0av4kq94jfjr847fxgvvnlxgx0db-python3.14-pydantic-monty-runtime-1.7.0-dist \
  /nix/store/sfkdp35nxa72bpda5nq7f74hxd0i8h1k-python3.14-pydantic-monty-1.7.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- open-webui

  :white_check_mark: 6 packages built:

- python313Packages.pydantic-monty-runtime
- python313Packages.pydantic-monty-client
- python313Packages.pydantic-monty_1
- python314Packages.pydantic-monty-runtime
- python314Packages.pydantic-monty-client
- python314Packages.pydantic-monty_1
