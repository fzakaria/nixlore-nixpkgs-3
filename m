From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac-unstable: 26.07.0-unstable-2026-11-18 -> 26.07.0-unstable-2026-12-17
Date: Mon, 30 Nov 2026 12:28:03 +0000
Message-ID: <595530.c7278477196@nixpkgs.nixlore.dev>
In-Reply-To: <595530@nixpkgs.nixlore.dev>
References: <595530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595530#issuecomment-7278477196
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130122803.2t3Vd_i2AQc3V5B7zun4FlhG2ixQWU3apXw4eW_QUFw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595530`
Commit: [`66c82c727714cef071a02aac8ffc6ade00dcb894`](https://github.com/NixOS/nixpkgs/commit/66c82c727714cef071a02aac8ffc6ade00dcb894) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66c82c727714cef071a02aac8ffc6ade00dcb894..pull/595530/head))
Merge: [`6e5edbaf539ca13b81c147673a6c1194f16349d4`](https://github.com/NixOS/nixpkgs/commit/6e5edbaf539ca13b81c147673a6c1194f16349d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46417605095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qf7rygrg4gs903abqcj027w6wq7jmmgw-gpac-26.07.0-unstable-2026-11-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdcg9zis3w2bdkjj9rcm23fk9w2vhzxm-gpac-26.07.0-unstable-2026-11-27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nyqsajdb0hdd0q3zkqszz2n5a3inxhqf-gpac-26.07.0-unstable-2026-11-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gpac-unstable
