From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: start nspawn in the supervisor subgroup
Date: Sat, 02 Jan 2027 04:15:36 +0000
Message-ID: <583993.c8298635085@nixpkgs.nixlore.dev>
In-Reply-To: <583993@nixpkgs.nixlore.dev>
References: <583993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583993#issuecomment-8298635085
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 583993 -p nixosTests.containers-unified-hierarchy -p nixosTests.containers-imperative -p nixosTests.containers-ephemeral -p nixosTests.containers-nested`
Commit: [`13554e828c109937b7041da262bbc31c6c515c86`](https://github.com/NixOS/nixpkgs/commit/13554e828c109937b7041da262bbc31c6c515c86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13554e828c109937b7041da262bbc31c6c515c86..pull/583993/head))
Merge: [`79b3338c00b78416f734c9aadd42db6c87fbe15f`](https://github.com/NixOS/nixpkgs/commit/79b3338c00b78416f734c9aadd42db6c87fbe15f)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246437035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/y891ca8rq4pr1syi2if5gkscnhp61r98-vm-test-run-containers-imperative \
  /nix/store/zcxb1pmj6d9i4s06hr70c00xd16zsg8h-vm-test-run-containers-ephemeral \
  /nix/store/0hfjmds1hdbks76n7j3hyddrxbkam3zr-vm-test-run-nested \
  /nix/store/biii4hl99cgndv33nwz41a1zrg154pmc-vm-test-run-containers-unified-hierarchy
```
---
### `x86_64-linux`
:white_check_mark: 4 tests built:

- nixosTests.containers-ephemeral
- nixosTests.containers-nested
- nixosTests.containers-unified-hierarchy
- nixosTests.containers-imperative
