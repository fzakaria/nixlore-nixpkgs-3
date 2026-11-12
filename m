From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: 6.1.1 -> 6.1.1-preprod
Date: Thu, 12 Nov 2026 15:07:08 +0000
Message-ID: <587091.c6827330273@nixpkgs.nixlore.dev>
In-Reply-To: <587091@nixpkgs.nixlore.dev>
References: <587091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587091#issuecomment-6827330273
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112150708.nKGeCXVWWvyROsGNzK6FM0Rd2BCpplPJiV9Fm1v7rwU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587091`
Commit: [`09e6178dbebe69f9d60fce94ab8b6eae794dd89e`](https://github.com/NixOS/nixpkgs/commit/09e6178dbebe69f9d60fce94ab8b6eae794dd89e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09e6178dbebe69f9d60fce94ab8b6eae794dd89e..pull/587091/head))
Merge: [`8e6215830e8833061657b2da669d5cdf0c938b94`](https://github.com/NixOS/nixpkgs/commit/8e6215830e8833061657b2da669d5cdf0c938b94)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43243290209/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jglzcys92035l9dc3lcm14h3bqix01wd-lasuite-docs-6.0.4-preprod-dist \
  /nix/store/yxpx9nyrv3qzmcplbqayp82qp40a7f7d-lasuite-docs-6.0.4-preprod
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- lasuite-docs

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- lasuite-docs
