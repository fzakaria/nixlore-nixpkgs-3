From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 17:27:57 +0000
Message-ID: <607618.c8098988411@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618#issuecomment-8098988411
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607618 --extra-nixpkgs-config '{ packageOverrides = p: { npm-lockfile-fix = p.npm-lockfile-fix.overrideAttrs (_: { postPatch = "substituteInPlace setup.py --replace-fail 0.1.0 0.1.1"; }); }; }'`
Commit: [`47123235c793ee9bda936f01354de385364e173b`](https://github.com/NixOS/nixpkgs/commit/47123235c793ee9bda936f01354de385364e173b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47123235c793ee9bda936f01354de385364e173b..pull/607618/head))
Merge: [`24debbea6628bf4a1858cf89d5e623e7bd5c8e1b`](https://github.com/NixOS/nixpkgs/commit/24debbea6628bf4a1858cf89d5e623e7bd5c8e1b)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/51979019737/attempts/1

---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pandoc-drawio-filter

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pandoc-drawio-filter

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- pandoc-drawio-filter
