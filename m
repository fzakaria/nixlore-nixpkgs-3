From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost-cli: 1.32.2 -> 1.35.1
Date: Fri, 23 Oct 2026 01:05:55 +0000
Message-ID: <560981.c6354895091@nixpkgs.nixlore.dev>
In-Reply-To: <560981@nixpkgs.nixlore.dev>
References: <560981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560981#issuecomment-6354895091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023010555.CioPkxIPjol1PGWK_ZXPDpBrQyoOf94tKpfWQJntbTg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560981`
Commit: [`a79cb1b39f2bfd3f22d2107013de897fc785d692`](https://github.com/NixOS/nixpkgs/commit/a79cb1b39f2bfd3f22d2107013de897fc785d692) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a79cb1b39f2bfd3f22d2107013de897fc785d692..pull/560981/head))
Merge: [`d1d8c1cd8804706c3e4ce19d4be095bfaf4a78aa`](https://github.com/NixOS/nixpkgs/commit/d1d8c1cd8804706c3e4ce19d4be095bfaf4a78aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39881208872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b1pij9vkqjcj75i1kfya90ji7sc46d5h-ghost-cli-1.33.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lj7wxa4s4k62mf0kkvcjl6bhy384abs3-ghost-cli-1.33.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghost-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghost-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghost-cli
