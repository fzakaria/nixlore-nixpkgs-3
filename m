From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Tue, 10 Nov 2026 20:11:40 +0000
Message-ID: <581268.c6778096014@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#issuecomment-6778096014
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110201140.b64XZx91pXPpdlnYzv2wXm3HoKB0UB0tpQytBCSKPrQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581268`
Commit: [`e0cf44cb866b0474f4483496f5e23f4a6a22d00e`](https://github.com/NixOS/nixpkgs/commit/e0cf44cb866b0474f4483496f5e23f4a6a22d00e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0cf44cb866b0474f4483496f5e23f4a6a22d00e..pull/581268/head))
Merge: [`736e8c0ffefdcee28460ca7741ea073b1e1df2c3`](https://github.com/NixOS/nixpkgs/commit/736e8c0ffefdcee28460ca7741ea073b1e1df2c3)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42891225098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/c7bnwyfg02vpwqqw6bar9m0d33h0dc92-bindery-1.46.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/phaajrdbs4yvsj4avf17ac5bqmfjfing-bindery-1.46.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bindery

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bindery

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- bindery
