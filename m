From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 17.0.1 -> 17.0.3
Date: Tue, 24 Nov 2026 05:15:53 +0000
Message-ID: <592320.c7122782585@nixpkgs.nixlore.dev>
In-Reply-To: <592320@nixpkgs.nixlore.dev>
References: <592320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592320#issuecomment-7122782585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124051553.KsULJAjEEz82AH-gEWG-wfD5smwl-laZsJa8h_zVmUk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592320`
Commit: [`e743a410e8884db839df7e8e319dd5f77d7b4d97`](https://github.com/NixOS/nixpkgs/commit/e743a410e8884db839df7e8e319dd5f77d7b4d97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e743a410e8884db839df7e8e319dd5f77d7b4d97..pull/592320/head))
Merge: [`b0e68d39dcd28b2e517bbc1fdbe5dd1487d29373`](https://github.com/NixOS/nixpkgs/commit/b0e68d39dcd28b2e517bbc1fdbe5dd1487d29373)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45330902355/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b451vcldfv67vgdyx4mq9if89frpyc6j-010editor-17.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rf4pqivq84dyaijgg4ffk9rdpfahmaf3-010editor-17.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- _010editor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- _010editor
