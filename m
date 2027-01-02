From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omawrite: init at 0.7.8
Date: Sat, 02 Jan 2027 04:13:28 +0000
Message-ID: <587624.c8298591014@nixpkgs.nixlore.dev>
In-Reply-To: <587624@nixpkgs.nixlore.dev>
References: <587624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587624#issuecomment-8298591014
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`51f61dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/51f61dd32a95b5d2e953d060153c1b6792aee7dd))

Command: `nixpkgs-review pr 587624`
Commit: [`bc18d8554971982657d064d70539aa2278b6bdbc`](https://github.com/NixOS/nixpkgs/commit/bc18d8554971982657d064d70539aa2278b6bdbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc18d8554971982657d064d70539aa2278b6bdbc..pull/587624/head))
Merge: [`06c08b447e253dcd21364f9244f44a5da872a31d`](https://github.com/NixOS/nixpkgs/commit/06c08b447e253dcd21364f9244f44a5da872a31d)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/53246365221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/l1nyshavd4c52fraqhiaxy207qhx19a5-omawrite-0.7.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/jfqv4x6qcx9dz2plrgwj5y9qcpg9gx03-omawrite-0.7.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- omawrite

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- omawrite
