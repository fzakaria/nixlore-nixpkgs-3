From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-the-package-names: 2.0.2625 -> 2.0.2657
Date: Fri, 27 Nov 2026 10:34:23 +0000
Message-ID: <593974.c7216047152@nixpkgs.nixlore.dev>
In-Reply-To: <593974@nixpkgs.nixlore.dev>
References: <593974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593974#issuecomment-7216047152
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127103423.OyE2Ev2JA_PzDQXI9FQRPRxsUf8J3Q3BXkgiQNed6xU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593974`
Commit: [`83508c8c441a10ba33c86ef65f5767be0b5d9989`](https://github.com/NixOS/nixpkgs/commit/83508c8c441a10ba33c86ef65f5767be0b5d9989) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83508c8c441a10ba33c86ef65f5767be0b5d9989..pull/593974/head))
Merge: [`7342322f2066c34b03e4b9713f570fafa6defdb2`](https://github.com/NixOS/nixpkgs/commit/7342322f2066c34b03e4b9713f570fafa6defdb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981664922/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0c8bm32g18h88ag74am7pzjkhzhyxnrg-all-the-package-names-2.0.2637
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4781wqdpc70w85j6va5ky5kv13k9yjp5-all-the-package-names-2.0.2637
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li469h7bff53lwr8msdcdzyq7b4dpcg0-all-the-package-names-2.0.2637
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- all-the-package-names

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- all-the-package-names

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- all-the-package-names
