From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Tue, 15 Dec 2026 11:48:11 +0000
Message-ID: <566475.c7733803666@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#issuecomment-7733803666
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215114811.aXSZRmJ5bxhkPFwpWuHeJG05xjE5ob_2Tu1tNoDVnWo@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 566475 --tests`
Commit: [`dab5a170ce77c632d24045cb4e203deea8453b61`](https://github.com/NixOS/nixpkgs/commit/dab5a170ce77c632d24045cb4e203deea8453b61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dab5a170ce77c632d24045cb4e203deea8453b61..pull/566475/head))
Merge: [`8b8034bc5d94fcd88be656236631e719df514ea4`](https://github.com/NixOS/nixpkgs/commit/8b8034bc5d94fcd88be656236631e719df514ea4)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/49530266401/attempts/1

---
### `x86_64-linux`
:white_check_mark: 15 packages built:

- gramps-web
- gramps
- python313Packages.gedcom7
- python313Packages.gramps
- python313Packages.gramps-gedcom7
- python313Packages.gramps-object-query-language
- python313Packages.yclade
- python313Packages.flask-smorest
- python314Packages.gedcom7
- python314Packages.flask-smorest
- python314Packages.gramps-gedcom7
- python314Packages.gramps-object-query-language
- python314Packages.yclade
- python314Packages.gramps
- gramps-webapi

---
### `aarch64-linux`
:x: 1 package failed to build:

- gramps-webapi
:white_check_mark: 14 packages built:

- gramps-web
- gramps
- python313Packages.gedcom7
- python313Packages.gramps
- python313Packages.gramps-gedcom7
- python313Packages.gramps-object-query-language
- python313Packages.yclade
- python313Packages.flask-smorest
- python314Packages.gedcom7
- python314Packages.gramps
- python314Packages.gramps-gedcom7
- python314Packages.gramps-object-query-language
- python314Packages.yclade
- python314Packages.flask-smorest

---
> [!NOTE]
> The `aarch64-linux` failure of `gramps-webapi` is unrelated to this PR. It fails because a dependency failed: `python314Packages.pytest-check` (pulled in through `flask-limiter`).
