From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 4.3.0 -> 4.22.0
Date: Sun, 25 Oct 2026 01:01:00 +0000
Message-ID: <576436.c6391702322@nixpkgs.nixlore.dev>
In-Reply-To: <576436@nixpkgs.nixlore.dev>
References: <576436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576436#issuecomment-6391702322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025010100.QIEu9c1BpI3OIC4RLT_DAEyqWrpp_fnVFYaPGihz23A@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576436`
Commit: [`62b804865e16fc774ff2c9d1c783df764732f344`](https://github.com/NixOS/nixpkgs/commit/62b804865e16fc774ff2c9d1c783df764732f344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62b804865e16fc774ff2c9d1c783df764732f344..pull/576436/head))
Merge: [`4f4f4ed58a3f4343ed192b427324489df7610ff8`](https://github.com/NixOS/nixpkgs/commit/4f4f4ed58a3f4343ed192b427324489df7610ff8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40148025523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/687ln5k5bbbb07c2smhk5ngjzamb2hma-buildkite-agent-4.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3k8max3cmb0189bs74b0kn13jzb5day1-buildkite-agent-4.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/habc3y3mj6dinf7nnqqwkq6fc0qxl7y1-buildkite-agent-4.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buildkite-agent
