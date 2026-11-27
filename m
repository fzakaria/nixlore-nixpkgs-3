From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-matter-hub: 2.0.60 -> 2.1.1
Date: Fri, 27 Nov 2026 12:11:07 +0000
Message-ID: <594017.c7217938564@nixpkgs.nixlore.dev>
In-Reply-To: <594017@nixpkgs.nixlore.dev>
References: <594017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594017#issuecomment-7217938564
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127121107.GQ5hhW6ah1mCiQtsoFFNRpnDTxWxwsSk_tapJfNk3Iw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594017`
Commit: [`b17959d55b47a6159f3efd2f03283b9ad514c19f`](https://github.com/NixOS/nixpkgs/commit/b17959d55b47a6159f3efd2f03283b9ad514c19f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b17959d55b47a6159f3efd2f03283b9ad514c19f..pull/594017/head))
Merge: [`d79c4131c9b49851196e3d2df7c13afcff870dfe`](https://github.com/NixOS/nixpkgs/commit/d79c4131c9b49851196e3d2df7c13afcff870dfe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994456152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hp4wl1xw2xv8w3z63v5xpf4njz5j66mz-home-assistant-matter-hub-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhdd5r7549f5xz05bh5qb1z9azdl4mbv-home-assistant-matter-hub-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0d6c0rqwm5rjbwnmfag95wnv3hvvlqsf-home-assistant-matter-hub-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-matter-hub

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-matter-hub

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-matter-hub
