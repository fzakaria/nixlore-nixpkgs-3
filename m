From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rimstack: 1.1.0 -> 1.2.1
Date: Sun, 20 Dec 2026 21:51:46 +0000
Message-ID: <605222.c7895253204@nixpkgs.nixlore.dev>
In-Reply-To: <605222@nixpkgs.nixlore.dev>
References: <605222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605222#issuecomment-7895253204
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 605222`
Commit: [`9ba765d841e9086c41094f85a11b3b81c4f37516`](https://github.com/NixOS/nixpkgs/commit/9ba765d841e9086c41094f85a11b3b81c4f37516) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ba765d841e9086c41094f85a11b3b81c4f37516..pull/605222/head))
Merge: [`2a9e9e6417c16f0e210713d36c4ce5808a81c174`](https://github.com/NixOS/nixpkgs/commit/2a9e9e6417c16f0e210713d36c4ce5808a81c174)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/50682930090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7z0wiakq34s12gbh2zxxylms172d9k13-rimstack-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mri9xd8dnhf01glfnb7a3l55jycjv1hq-rimstack-1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rimstack

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rimstack
