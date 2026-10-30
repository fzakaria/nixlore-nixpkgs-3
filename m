From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bosh-cli: 7.10.8 -> 7.11.4
Date: Fri, 30 Oct 2026 21:00:35 +0000
Message-ID: <552547.c6533358429@nixpkgs.nixlore.dev>
In-Reply-To: <552547@nixpkgs.nixlore.dev>
References: <552547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552547#issuecomment-6533358429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030210035.f53dhEVqFRsiBso2lKGMdQ0dcXyzVfqXi59CTnDVNto@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 552547`
Commit: [`5e846b472951725fe98c672a7ee3ec835d3c68b5`](https://github.com/NixOS/nixpkgs/commit/5e846b472951725fe98c672a7ee3ec835d3c68b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e846b472951725fe98c672a7ee3ec835d3c68b5..pull/552547/head))
Merge: [`4f13ad9d323f5c666326ba9c8d1284ca5c654088`](https://github.com/NixOS/nixpkgs/commit/4f13ad9d323f5c666326ba9c8d1284ca5c654088)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41126920580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r30icf432kshb1bs33h1wypmx4qp20ki-bosh-cli-7.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nxanx23cngl0hqbc22yqiks1w938mny-bosh-cli-7.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akarfnbvjwk27zvmczi1kh9kqrj9hldw-bosh-cli-7.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bosh-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bosh-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bosh-cli
