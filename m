From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Fri, 06 Nov 2026 15:24:17 +0000
Message-ID: <584013.c6688407529@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#issuecomment-6688407529
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106152417.3r2MbNkUYfKOgN2l-vq8nBofIJ83RmmoE0DMOwflNkc@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 584013`
Commit: [`963fdb966cdbdc924e514c9378d2ea693a0e367f`](https://github.com/NixOS/nixpkgs/commit/963fdb966cdbdc924e514c9378d2ea693a0e367f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/963fdb966cdbdc924e514c9378d2ea693a0e367f..pull/584013/head))
Merge: [`44a9655a73692afe02e6a30e44391f702591fdbb`](https://github.com/NixOS/nixpkgs/commit/44a9655a73692afe02e6a30e44391f702591fdbb)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42240500189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1gy2w3rhkh111ylpv1qxh21ahxv1i2hs-anytype-cli-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2kzzr8zji2rwh7q18shi5c87v21mjq9v-anytype-cli-0.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- anytype-cli
