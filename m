From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Fri, 18 Dec 2026 00:41:24 +0000
Message-ID: <600960.c7826009607@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#issuecomment-7826009607
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 600960 -p nixosTests.pocket-id`
Commit: [`bf80acdde8f61bdb04bbb7de1784d3690f5a0ef8`](https://github.com/NixOS/nixpkgs/commit/bf80acdde8f61bdb04bbb7de1784d3690f5a0ef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf80acdde8f61bdb04bbb7de1784d3690f5a0ef8..pull/600960/head))
Merge: [`633126eb96e4ef95ca432ac3a9e937329fdeee01`](https://github.com/NixOS/nixpkgs/commit/633126eb96e4ef95ca432ac3a9e937329fdeee01)

Triggered by @gepbird (29818440)
Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/50193234777/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/jmbh69cf8rkk0li1wl771bcnrlvampz4-vm-test-run-pocket-id
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- nixosTests.pocket-id

---
### `aarch64-linux`
:grey_question: 1 package not supported on this runner:

- nixosTests.pocket-id
