From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-proxy: 0.17.19 -> 0.17.31
Date: Fri, 23 Oct 2026 12:28:34 +0000
Message-ID: <551806.c6364880321@nixpkgs.nixlore.dev>
In-Reply-To: <551806@nixpkgs.nixlore.dev>
References: <551806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551806#issuecomment-6364880321
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023122834.vSGkFZV5AOP9utlD4hqDmgXRz6V4InZqkwWWO-5_ITw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551806`
Commit: [`0f35fe493b280386331e2129b79eb04893304e04`](https://github.com/NixOS/nixpkgs/commit/0f35fe493b280386331e2129b79eb04893304e04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f35fe493b280386331e2129b79eb04893304e04..pull/551806/head))
Merge: [`a8c5ba2854405df7bf7a9094e3fc9014ef1a3f1b`](https://github.com/NixOS/nixpkgs/commit/a8c5ba2854405df7bf7a9094e3fc9014ef1a3f1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39952681558/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rhzrjczmkbc9w1pf9jy9zy7q24c0w8qz-heimdall-proxy-0.17.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lylica16kr12mqd9q28bdlddfvdwm43-heimdall-proxy-0.17.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j80qp078zx3ik6vw3g5xz2wb1azgrfn6-heimdall-proxy-0.17.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- heimdall-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- heimdall-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- heimdall-proxy
