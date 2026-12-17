From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbsigntool: backport upstream patch for openssl providers
Date: Thu, 17 Dec 2026 13:18:37 +0000
Message-ID: <602562.c7807217850@nixpkgs.nixlore.dev>
In-Reply-To: <602562@nixpkgs.nixlore.dev>
References: <602562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602562#issuecomment-7807217850
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 602562`
Commit: [`39c42227277b660a00d55a33a316f0cb603ecacd`](https://github.com/NixOS/nixpkgs/commit/39c42227277b660a00d55a33a316f0cb603ecacd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39c42227277b660a00d55a33a316f0cb603ecacd..pull/602562/head))
Merge: [`805484744b514a8aa2f80b34ab168e82be37a31d`](https://github.com/NixOS/nixpkgs/commit/805484744b514a8aa2f80b34ab168e82be37a31d)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/50061684011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/3an0j46mggnpb7xgrk2hgcdis0s2p18d-sbsigntool-0.9.5 \
  /nix/store/i5dhx8kaaa4yzwrr8lckjnbdcasj1ij0-efitools-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/s5nvr9fzcr4wzzsqj83aj30g5f9n1jax-sbsigntool-0.9.5 \
  /nix/store/s1qc38qwcij4m4hnmxm13yih02hri5f1-efitools-1.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sbsigntool
- efitools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sbsigntool
- efitools
