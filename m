From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bosh-cli: 7.10.8 -> 7.11.4
Date: Fri, 23 Oct 2026 12:03:53 +0000
Message-ID: <552547.c6364438662@nixpkgs.nixlore.dev>
In-Reply-To: <552547@nixpkgs.nixlore.dev>
References: <552547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552547#issuecomment-6364438662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023120353.TY8JaSMJK9KM2qR4aQmwCz43Ld9dkrZuvfKeuAPQa4s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552547`
Commit: [`b5bf2d9bb4f6061d76b3759a73296ca014527d83`](https://github.com/NixOS/nixpkgs/commit/b5bf2d9bb4f6061d76b3759a73296ca014527d83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5bf2d9bb4f6061d76b3759a73296ca014527d83..pull/552547/head))
Merge: [`0e847fa3d0e62d71747e35519185b1b9861c8a45`](https://github.com/NixOS/nixpkgs/commit/0e847fa3d0e62d71747e35519185b1b9861c8a45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39949056411/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkxx8g98xsnrwxhi9vq73912qaka6n6w-bosh-cli-7.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pn256z8phnb8w06agmd01l2r882dw431-bosh-cli-7.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qi5xp8ldq42d98gljw918mzn79i0n4rm-bosh-cli-7.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bosh-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bosh-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bosh-cli
