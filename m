From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monologue: init at 0.4.1
Date: Sat, 02 Jan 2027 04:13:10 +0000
Message-ID: <587620.c8298583981@nixpkgs.nixlore.dev>
In-Reply-To: <587620@nixpkgs.nixlore.dev>
References: <587620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587620#issuecomment-8298583981
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 587620`
Commit: [`1c7e9fddf25a1d5eefae5bc4133ae4970e7dc6e9`](https://github.com/NixOS/nixpkgs/commit/1c7e9fddf25a1d5eefae5bc4133ae4970e7dc6e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c7e9fddf25a1d5eefae5bc4133ae4970e7dc6e9..pull/587620/head))
Merge: [`3256c9f60661b99e0f413a395038ec2a993b1456`](https://github.com/NixOS/nixpkgs/commit/3256c9f60661b99e0f413a395038ec2a993b1456)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246369018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/ffki3np82gkkcnks7f2vvswwxjmlw0xk-monologue-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/985hhnr7drj5y5lsi20ccjyp59nkxric-monologue-0.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- monologue

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- monologue
