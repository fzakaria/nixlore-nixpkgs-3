From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcxdumptool: 7.1.2 -> 8.1.1
Date: Fri, 30 Oct 2026 06:25:46 +0000
Message-ID: <579047.c6516466902@nixpkgs.nixlore.dev>
In-Reply-To: <579047@nixpkgs.nixlore.dev>
References: <579047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579047#issuecomment-6516466902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030062546.x3dpF5qSZPjVcf19MZnmocSnYevx7j74eKIRFjOex34@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579047`
Commit: [`f6bdeb466b1974e83b4732692828184e7aa5fa8c`](https://github.com/NixOS/nixpkgs/commit/f6bdeb466b1974e83b4732692828184e7aa5fa8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6bdeb466b1974e83b4732692828184e7aa5fa8c..pull/579047/head))
Merge: [`a0ed5035b954b847381a06209f3a838006a4b5ee`](https://github.com/NixOS/nixpkgs/commit/a0ed5035b954b847381a06209f3a838006a4b5ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013777758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mspbysq68fsvwwd2kqmrj6l26dg6jnk8-wifite2-2.7.0-dist \
  /nix/store/a8mkym5xgrqsj3ynji7v39cj10n914sf-hcxdumptool-8.0.0 \
  /nix/store/m5fr44iisdcgyw0dgf8nkiy72wpkrnx6-wifite2-2.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8vih73j53mfbg633vgk20qk9ab4wmsb-hcxdumptool-8.0.0 \
  /nix/store/y87qcxxv6gl8zr253v5ynlgii3l3hcw6-wifite2-2.7.0 \
  /nix/store/f84liv86rmml8sgz5mgh3bdxjvfjf0g6-wifite2-2.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hcxdumptool
- wifite2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hcxdumptool
- wifite2
