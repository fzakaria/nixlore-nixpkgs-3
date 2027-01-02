From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesh-llm: 0.80.0 -> 0.81.0, skippy-native-runtime: 0.80.0 -> 0.80.13
Date: Sat, 02 Jan 2027 05:13:41 +0000
Message-ID: <601200.c8299565432@nixpkgs.nixlore.dev>
In-Reply-To: <601200@nixpkgs.nixlore.dev>
References: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200#issuecomment-8299565432
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 601200`
Commit: [`ab901efbebef99bbd076ac6634a5d6d0f5d6fc12`](https://github.com/NixOS/nixpkgs/commit/ab901efbebef99bbd076ac6634a5d6d0f5d6fc12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab901efbebef99bbd076ac6634a5d6d0f5d6fc12..pull/601200/head))
Merge: [`15958730b3fd41b10ca79604c35e108a0986db7b`](https://github.com/NixOS/nixpkgs/commit/15958730b3fd41b10ca79604c35e108a0986db7b)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246433590/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/3np2zyix1fri1qn2lzdbm9xcyqjqhnyc-mesh-llm-0.81.0 \
  /nix/store/rhlfjwab8jr0n3fdkydd1i3x32bsv6wz-skippy-native-runtime-0.80.13-dev \
  /nix/store/kr2qgkvcdzhfn2ad8ywdgfnhffadwscy-skippy-native-runtime-0.80.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/k9z8fxip4930p9mblf2p85b3w42kfbya-skippy-native-runtime-0.80.13-dev \
  /nix/store/mdqp8ai8gwd4pq7pr8akdjvfgnrf6mgq-skippy-native-runtime-0.80.13 \
  /nix/store/8lgrj3ckwadkzlp3b1bcyvyv7m86wwni-mesh-llm-0.81.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/0szzn2p5dwxrivvl2smf830qj2hy70ad-skippy-native-runtime-0.80.13 \
  /nix/store/ff2wmd4cw3npsl74z0knrrkkmv6fbgj0-mesh-llm-0.81.0 \
  /nix/store/dma4fnf2h3vc374xsxxzyj11s07h7hk5-skippy-native-runtime-0.80.13-dev
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- skippy-native-runtime
- mesh-llm

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- skippy-native-runtime
- mesh-llm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- mesh-llm
- skippy-native-runtime
