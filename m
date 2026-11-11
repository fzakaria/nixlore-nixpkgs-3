From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolhive: 0.56.0 -> 0.81.0
Date: Wed, 11 Nov 2026 14:03:24 +0000
Message-ID: <584941.c6797910063@nixpkgs.nixlore.dev>
In-Reply-To: <584941@nixpkgs.nixlore.dev>
References: <584941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584941#issuecomment-6797910063
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111140324.Xlx0sguqkFwax_Vif7O2yhtfWgeqMpMoKWKXPkgiHQI@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584941`
Commit: [`546e835b4c3b2848de631a8ad18cca50fe984904`](https://github.com/NixOS/nixpkgs/commit/546e835b4c3b2848de631a8ad18cca50fe984904) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/546e835b4c3b2848de631a8ad18cca50fe984904..pull/584941/head))
Merge: [`2541babd91b9faa1b63734eddca1740460964dea`](https://github.com/NixOS/nixpkgs/commit/2541babd91b9faa1b63734eddca1740460964dea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43032033105/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ika3lbn4w6wh1vrfl7smpjkcswnhs58-toolhive-0.63.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2laym5s1ncx6vkq21vn7l14lpbrqxalx-toolhive-0.63.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhw4iylqqblk8r5rspgh03q7xxxaiwvf-toolhive-0.63.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- toolhive

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- toolhive

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- toolhive
