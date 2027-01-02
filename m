From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-cli: 1.0.101 -> 1.0.102
Date: Sat, 02 Jan 2027 07:59:02 +0000
Message-ID: <610472.c8302264461@nixpkgs.nixlore.dev>
In-Reply-To: <610472@nixpkgs.nixlore.dev>
References: <610472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610472#issuecomment-8302264461
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 610472`
Commit: [`9a21cc6f54d9555e268d7ce9180d6fd887637a2b`](https://github.com/NixOS/nixpkgs/commit/9a21cc6f54d9555e268d7ce9180d6fd887637a2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a21cc6f54d9555e268d7ce9180d6fd887637a2b..pull/610472/head))
Merge: [`1ff3132643ee7d2377451ace700f5b648087bec1`](https://github.com/NixOS/nixpkgs/commit/1ff3132643ee7d2377451ace700f5b648087bec1)

Triggered by @zehuajun (87254340)
Logs: https://github.com/zehuajun/nixpkgs-review-gha/actions/runs/53268994828/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://zehuajun-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    zehuajun-nixpkgs-review.cachix.org-1:q+oxVjBGAO1WWAwqo2hZJjVy7v1yf6xMlELXy8WJzFI=
  ' \
  /nix/store/w84y1l9i8s49jg08jphrs9x4s1sscx76-lark-cli-1.0.102
```
---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lark-cli
