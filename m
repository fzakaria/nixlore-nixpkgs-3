From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raiderio-client: 6.0.4 -> 6.1.1
Date: Thu, 26 Nov 2026 01:29:46 +0000
Message-ID: <593196.c7179828134@nixpkgs.nixlore.dev>
In-Reply-To: <593196@nixpkgs.nixlore.dev>
References: <593196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593196#issuecomment-7179828134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126012946.XY4giLkRI8vRzPrzPYk38x4PId569om7JkSAsWuCZCk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593196`
Commit: [`7499488b3bf5d6ff7066d575cca6eb2fe5ed96ef`](https://github.com/NixOS/nixpkgs/commit/7499488b3bf5d6ff7066d575cca6eb2fe5ed96ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7499488b3bf5d6ff7066d575cca6eb2fe5ed96ef..pull/593196/head))
Merge: [`c0329b5280ef5329234a553c12c2a777112b46d9`](https://github.com/NixOS/nixpkgs/commit/c0329b5280ef5329234a553c12c2a777112b46d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735863866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sg7py61whhckvwkfncgppfin3x21bc6r-raiderio-client-6.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- raiderio-client

---
### `aarch64-linux`

  :x: 1 package failed to build:

- raiderio-client
