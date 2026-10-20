From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 1.14.0 -> 2.4.2
Date: Tue, 20 Oct 2026 05:35:24 +0000
Message-ID: <574691.c6284192981@nixpkgs.nixlore.dev>
In-Reply-To: <574691@nixpkgs.nixlore.dev>
References: <574691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574691#issuecomment-6284192981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020053524._c099FQfT9t4SHu4uVlIxZv09roCsT4ldvwhPAjHRO8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574691`
Commit: [`4b4e43a7f14ec5df5c3cae3a4009d1e8014a59e7`](https://github.com/NixOS/nixpkgs/commit/4b4e43a7f14ec5df5c3cae3a4009d1e8014a59e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b4e43a7f14ec5df5c3cae3a4009d1e8014a59e7..pull/574691/head))
Merge: [`41477897087461438afbab2b120a70c39c0d453d`](https://github.com/NixOS/nixpkgs/commit/41477897087461438afbab2b120a70c39c0d453d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374616788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4agbi7m9lnd55mnzr7shd6lnprxfb18y-github-mcp-server-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpbsi8qm2kbbs36y4adfyi93n0v3qwyk-github-mcp-server-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/al3133xcajcb9wz3fm3msx45pmwsfyk8-github-mcp-server-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-mcp-server
