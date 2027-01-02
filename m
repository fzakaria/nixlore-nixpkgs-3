From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hype: init at 0.7.1
Date: Sat, 02 Jan 2027 04:12:51 +0000
Message-ID: <587621.c8298575861@nixpkgs.nixlore.dev>
In-Reply-To: <587621@nixpkgs.nixlore.dev>
References: <587621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587621#issuecomment-8298575861
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 587621`
Commit: [`a3a640b534aeef9311c3fbc46c17107a03166421`](https://github.com/NixOS/nixpkgs/commit/a3a640b534aeef9311c3fbc46c17107a03166421) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3a640b534aeef9311c3fbc46c17107a03166421..pull/587621/head))
Merge: [`8277dfbbf783d099936b8faf57d92c7ad5871249`](https://github.com/NixOS/nixpkgs/commit/8277dfbbf783d099936b8faf57d92c7ad5871249)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246372469/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/qslna52qz62yyrzi2pfpx500hwfkvmai-hype-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/0msdjlsghal1n70w7kgz0hdijsvman97-hype-0.7.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hype

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hype
