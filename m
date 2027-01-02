From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buzz-relay: init at 0.3.0, nixos/buzz-relay: init module
Date: Sat, 02 Jan 2027 13:19:16 +0000
Message-ID: <574877.c8307756609@nixpkgs.nixlore.dev>
In-Reply-To: <574877@nixpkgs.nixlore.dev>
References: <574877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574877#issuecomment-8307756609
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 574877 -p buzz-relay.tests.pair-relay`
Commit: [`f65a34d530f2ac213266544e5c244326bd56037c`](https://github.com/NixOS/nixpkgs/commit/f65a34d530f2ac213266544e5c244326bd56037c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f65a34d530f2ac213266544e5c244326bd56037c..pull/574877/head))
Merge: [`f9c35314a2a3e92cb61b696454b2f213cfe1e5e0`](https://github.com/NixOS/nixpkgs/commit/f9c35314a2a3e92cb61b696454b2f213cfe1e5e0)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53300404970/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/7bbckw50kax9r0rqjc3d6ics8rx2qail-buzz-pair-relay-roundtrip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/l847alm1yp5cv99dmcm54lxam4rgnha4-buzz-pair-relay-roundtrip
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/v2pwfgwcdbi1ky50k0kyi1h2rlc0qi9g-buzz-pair-relay-roundtrip
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- buzz-relay.tests.pair-relay

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- buzz-relay.tests.pair-relay

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- buzz-relay.tests.pair-relay
