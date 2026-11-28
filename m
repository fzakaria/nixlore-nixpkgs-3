From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] althttpd: 0-unstable-2026-10-29 -> 0-unstable-2026-12-25
Date: Sat, 28 Nov 2026 12:27:11 +0000
Message-ID: <594521.c7239236938@nixpkgs.nixlore.dev>
In-Reply-To: <594521@nixpkgs.nixlore.dev>
References: <594521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594521#issuecomment-7239236938
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128122711.YqBrrztDutSVusUSCGsAkQcQYh9IwJBUCMcw0jf9N-4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594521`
Commit: [`24831bea8fe08f67acea7506ec67effac5787ecd`](https://github.com/NixOS/nixpkgs/commit/24831bea8fe08f67acea7506ec67effac5787ecd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24831bea8fe08f67acea7506ec67effac5787ecd..pull/594521/head))
Merge: [`1e348915d7c2bd796ecd813f702a9059cc1457f9`](https://github.com/NixOS/nixpkgs/commit/1e348915d7c2bd796ecd813f702a9059cc1457f9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143993015/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msalkwkklf9zmhrjir8czvnbbpqf4h39-althttpd-0-unstable-2026-11-26
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- althttpd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- althttpd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- althttpd
