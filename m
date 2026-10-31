From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.30.11 -> 2.31.7
Date: Sat, 31 Oct 2026 05:31:30 +0000
Message-ID: <556926.c6539591191@nixpkgs.nixlore.dev>
In-Reply-To: <556926@nixpkgs.nixlore.dev>
References: <556926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556926#issuecomment-6539591191
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031053130.DbeoiNIdVwmhCyHHneSd2xEtVM8sBkDw4Z750fawwxk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 556926`
Commit: [`6140bb0220ea49dbfbb04e0c5a216ceb0982f392`](https://github.com/NixOS/nixpkgs/commit/6140bb0220ea49dbfbb04e0c5a216ceb0982f392) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6140bb0220ea49dbfbb04e0c5a216ceb0982f392..pull/556926/head))
Merge: [`0698e3d00271e0a045dffe17165697b823032fbe`](https://github.com/NixOS/nixpkgs/commit/0698e3d00271e0a045dffe17165697b823032fbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172763882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52165yzkyril03ws838ws5r11ica02s7-ibus-typing-booster-2.31.3 \
  /nix/store/v7xfsjz5ywlx1jpkd56jy2l6qhvnlc5a-ibus-typing-booster-2.31.3-with-hunspell
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aqhhj87dari6i03jhb1rc0v010kinw0d-ibus-typing-booster-2.31.3 \
  /nix/store/1s7hd2263sxrsd1ckj6r3fcs06l6al2f-ibus-typing-booster-2.31.3-with-hunspell
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ibus-engines.typing-booster-unwrapped
- ibus-engines.typing-booster

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ibus-engines.typing-booster-unwrapped
- ibus-engines.typing-booster
