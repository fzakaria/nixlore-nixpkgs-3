From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnviewmp: 1.12.2 -> 1.12.4
Date: Sat, 21 Nov 2026 21:56:52 +0000
Message-ID: <591217.c7069831170@nixpkgs.nixlore.dev>
In-Reply-To: <591217@nixpkgs.nixlore.dev>
References: <591217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591217#issuecomment-7069831170
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121215652.dOwq7nYVyyvN4R833mMOX4dPEtoY-rBFLLpujbjX6wA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591217`
Commit: [`a913bc40086b97e82c105f518b141a0960783017`](https://github.com/NixOS/nixpkgs/commit/a913bc40086b97e82c105f518b141a0960783017) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a913bc40086b97e82c105f518b141a0960783017..pull/591217/head))
Merge: [`e6ad632bf3927cffd61501e14a8aa4beee76a65a`](https://github.com/NixOS/nixpkgs/commit/e6ad632bf3927cffd61501e14a8aa4beee76a65a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953919623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6ppaz1n86rbahrddp8wjpjrsgc85g5r-xnviewmp-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y48gw05g6wywdl921pdfqgi49k3fin17-xnviewmp-1.12.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xnviewmp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xnviewmp
