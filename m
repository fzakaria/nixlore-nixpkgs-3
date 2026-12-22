From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berd: init at 0.6.5
Date: Tue, 22 Dec 2026 15:02:23 +0000
Message-ID: <580616.c7955863848@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616#issuecomment-7955863848
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`df2601e`](https://github.com/Defelo/nixpkgs-review-gha/commit/df2601ef458a9f23d5b37cfe6e414c96ff15e22e))

Command: `nixpkgs-review pr 580616 -p berd -p block-catch -p berd.tests.sidecars -p berd.tests.goose-acp`
Commit: [`c01cf7182d182a4c463ea2e5347617e6846a9f25`](https://github.com/NixOS/nixpkgs/commit/c01cf7182d182a4c463ea2e5347617e6846a9f25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c01cf7182d182a4c463ea2e5347617e6846a9f25..pull/580616/head))
Merge: [`0809dbad043773faf5e8878455d04f30c538b216`](https://github.com/NixOS/nixpkgs/commit/0809dbad043773faf5e8878455d04f30c538b216)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/51080636606/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/43nkpsj3nsqnd75q3xgzzzyqa35wasd9-block-catch-0.5.1 \
  /nix/store/fgfipm11zdbjkp2ldg1rnpzkksyaprlv-berd-0.6.5 \
  /nix/store/rwgnvx81ay41g5dxb685vxndh36yhznf-berd-goose-acp-test \
  /nix/store/4vdvr9873w7p2daf0bgrq9sanf44mjsb-berd-sidecars-test
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- berd.tests.goose-acp
- berd.tests.sidecars
:white_check_mark: 2 packages built:

- berd
- block-catch
