From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-grip: 0.10.0 -> 0.12.0
Date: Fri, 30 Oct 2026 05:33:23 +0000
Message-ID: <580605.c6515788797@nixpkgs.nixlore.dev>
In-Reply-To: <580605@nixpkgs.nixlore.dev>
References: <580605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580605#issuecomment-6515788797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030053323.GfduBVQBBnh7e7mrVcqP4WZdr4MQYxTRiyYOlLZB-r8@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580605`
Commit: [`1d82f2324fcfb892db18c24d435e50ecef0039a5`](https://github.com/NixOS/nixpkgs/commit/1d82f2324fcfb892db18c24d435e50ecef0039a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d82f2324fcfb892db18c24d435e50ecef0039a5..pull/580605/head))
Merge: [`b92834f2c279f31e5315ef182503ad1c272288c7`](https://github.com/NixOS/nixpkgs/commit/b92834f2c279f31e5315ef182503ad1c272288c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008415871/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pvl0p4937gv18ihzxmrkb3dyck5xraaz-go-grip-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1q55x8aqn1xz4vbmy2gi4xsfnw8vzvyf-go-grip-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-grip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-grip

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-grip
