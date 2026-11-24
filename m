From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch-cli: 5.11.3 -> 5.13.0
Date: Tue, 24 Nov 2026 21:20:40 +0000
Message-ID: <592546.c7144804242@nixpkgs.nixlore.dev>
In-Reply-To: <592546@nixpkgs.nixlore.dev>
References: <592546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592546#issuecomment-7144804242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124212040.KHgsN_8UeUpO5CdvsGi6GOQLRoGZjB-k04nCN62hkNg@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592546`
Commit: [`ebd81f52856432a6cfc19b71ca14440b7400f8aa`](https://github.com/NixOS/nixpkgs/commit/ebd81f52856432a6cfc19b71ca14440b7400f8aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebd81f52856432a6cfc19b71ca14440b7400f8aa..pull/592546/head))
Merge: [`ddc2095702f9cfd73f934d299261d43a2632fabd`](https://github.com/NixOS/nixpkgs/commit/ddc2095702f9cfd73f934d299261d43a2632fabd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45485770931/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y5svi795kl4cc21s0vrcdp6v3g78w0l0-cc-switch-cli-5.11.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j22w6j7x94ij0s7kmz2lajn5nw0m7lj-cc-switch-cli-5.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cc-switch-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cc-switch-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cc-switch-cli
