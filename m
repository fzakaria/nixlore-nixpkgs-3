From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator: 0.58.1 -> 0.66.0
Date: Mon, 30 Nov 2026 00:10:54 +0000
Message-ID: <595165.c7265038508@nixpkgs.nixlore.dev>
In-Reply-To: <595165@nixpkgs.nixlore.dev>
References: <595165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595165#issuecomment-7265038508
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130001054.TdwIaRkBaitubXFGF9YHFTjatOcWs2EGaZsnLV2ZVe8@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595165`
Commit: [`78f3a108d218523f8ee6a1f508e0eba89ffe769a`](https://github.com/NixOS/nixpkgs/commit/78f3a108d218523f8ee6a1f508e0eba89ffe769a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78f3a108d218523f8ee6a1f508e0eba89ffe769a..pull/595165/head))
Merge: [`207ef06bb86e38784af3f9143bc0441a23d44909`](https://github.com/NixOS/nixpkgs/commit/207ef06bb86e38784af3f9143bc0441a23d44909)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326665569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qclnqjmspzi1265bk6pqpgy0p7cmxdar-fluxcd-operator-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ln64xkyvmf65g2x66dv858anfggc32r-fluxcd-operator-0.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fluxcd-operator
