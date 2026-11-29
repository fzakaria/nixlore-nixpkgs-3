From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 3.11.6 -> 4.1.0
Date: Sun, 29 Nov 2026 00:11:54 +0000
Message-ID: <594648.c7247943894@nixpkgs.nixlore.dev>
In-Reply-To: <594648@nixpkgs.nixlore.dev>
References: <594648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594648#issuecomment-7247943894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129001154.8bBIyEJmBh7bclQNH73DdfYkpeIs-F-dKyCNoomYm-Q@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594648`
Commit: [`6c83d39feccee5093dc2239be4ce6122f0f38eb4`](https://github.com/NixOS/nixpkgs/commit/6c83d39feccee5093dc2239be4ce6122f0f38eb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c83d39feccee5093dc2239be4ce6122f0f38eb4..pull/594648/head))
Merge: [`812daada65932d42fbdc1500fd9ac3cc5ae8f9c1`](https://github.com/NixOS/nixpkgs/commit/812daada65932d42fbdc1500fd9ac3cc5ae8f9c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204890061/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kazmrznlx73lhkpp4q0fk7ncwcl8v5vj-gcsfuse-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8wzzayvpk6w04wqv4dlxm63smawxxd8-gcsfuse-4.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcsfuse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcsfuse
