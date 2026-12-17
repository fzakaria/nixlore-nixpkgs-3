From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: fix static build
Date: Thu, 17 Dec 2026 13:31:22 +0000
Message-ID: <603649.c7807555853@nixpkgs.nixlore.dev>
In-Reply-To: <603649@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649#issuecomment-7807555853
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 603649`
Commit: [`b2052fed5ba247b88bec2198390685eb4e75f5e4`](https://github.com/NixOS/nixpkgs/commit/b2052fed5ba247b88bec2198390685eb4e75f5e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2052fed5ba247b88bec2198390685eb4e75f5e4..pull/603649/head))
Merge: [`9dc1d1313ba186699baf7d7cd6a509e0df331c81`](https://github.com/NixOS/nixpkgs/commit/9dc1d1313ba186699baf7d7cd6a509e0df331c81)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/50061759362/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/29kx319w3skmfjcaw425fj1m742yaqck-sccache-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/57n9sz0nhyaj8rhrq3rgkkfh5x56k35l-sccache-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sccache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sccache
