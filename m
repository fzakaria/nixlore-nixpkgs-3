From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: 0.19.2 -> 0.21.7
Date: Fri, 13 Nov 2026 08:23:50 +0000
Message-ID: <587237.c6847896507@nixpkgs.nixlore.dev>
In-Reply-To: <587237@nixpkgs.nixlore.dev>
References: <587237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587237#issuecomment-6847896507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113082350.cPLo7Up4qLP9qidXxKmeiC8ZhCStURMWcY6ko8Mz9DM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587237`
Commit: [`9085d4fc4809250fa720e8018ad3a6bc240fd75c`](https://github.com/NixOS/nixpkgs/commit/9085d4fc4809250fa720e8018ad3a6bc240fd75c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9085d4fc4809250fa720e8018ad3a6bc240fd75c..pull/587237/head))
Merge: [`b45091a1eb67a0abe81ea48cf1cb120f0e780f8e`](https://github.com/NixOS/nixpkgs/commit/b45091a1eb67a0abe81ea48cf1cb120f0e780f8e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43391542956/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pacg8za7qmscygjp99f8yz2gb8izmkl0-multi-scrobbler-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/was0xkjwcxy7fm5jhzpm6w57vb4cn3my-multi-scrobbler-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rj7hqcafr0jz2p99iikh39djxdfb1gm4-multi-scrobbler-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- multi-scrobbler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- multi-scrobbler
