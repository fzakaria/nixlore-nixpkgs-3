From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 5.1.5 -> 5.2.2
Date: Mon, 30 Nov 2026 11:11:48 +0000
Message-ID: <595505.c7276674592@nixpkgs.nixlore.dev>
In-Reply-To: <595505@nixpkgs.nixlore.dev>
References: <595505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595505#issuecomment-7276674592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130111148.hMZKg8TS2AskG6cLDauqGBUpf07Q28qy4pSmql38628@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595505`
Commit: [`f6ceebdfe82ded7dbadc00f0c76728b76d5bf31b`](https://github.com/NixOS/nixpkgs/commit/f6ceebdfe82ded7dbadc00f0c76728b76d5bf31b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6ceebdfe82ded7dbadc00f0c76728b76d5bf31b..pull/595505/head))
Merge: [`7d2ea7dbff89fc0b569cdb10f0aff5202e12931c`](https://github.com/NixOS/nixpkgs/commit/7d2ea7dbff89fc0b569cdb10f0aff5202e12931c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46406402417/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npxqhlv9r8xgbiwhyy704hwxp9v4xpfr-fluent-bit-5.2.1-dev \
  /nix/store/1hpcm1sh6kn7lnb3f2wdg1jxb4iszrpz-fluent-bit-5.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ji9z5x0w0h2b1yvsp5a5jk81xlkndijb-fluent-bit-5.2.1 \
  /nix/store/mpqqi6cc2zbh2ps452inrbnqyc41grjx-fluent-bit-5.2.1-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluent-bit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluent-bit
