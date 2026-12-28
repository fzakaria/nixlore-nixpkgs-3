From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxopt: fix darwin build with clang 23
Date: Mon, 28 Dec 2026 17:27:43 +0000
Message-ID: <608318.c8158521254@nixpkgs.nixlore.dev>
In-Reply-To: <608318@nixpkgs.nixlore.dev>
References: <608318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608318#issuecomment-8158521254
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#608318](https://github.com/NixOS/nixpkgs/pull/608318)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608318`
Commit: [`68e5e0c3f0b49c077dba2bbcd757fc4dcb300c5f`](https://github.com/NixOS/nixpkgs/commit/68e5e0c3f0b49c077dba2bbcd757fc4dcb300c5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68e5e0c3f0b49c077dba2bbcd757fc4dcb300c5f..pull/608318/head))
Merge: [`ad8f40e397a9be27838968c88f5df9fc315c49ce`](https://github.com/NixOS/nixpkgs/commit/ad8f40e397a9be27838968c88f5df9fc315c49ce)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/52214657103/attempts/13

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python314Packages.control
- python314Packages.jaxopt
- python314Packages.mim-solvers
- python314Packages.qpsolvers
- python314Packages.scikit-survival
- python315Packages.control

  :white_check_mark: 9 packages built:

- python314Packages.cvxopt
- python314Packages.cvxpy
- python314Packages.osqp
- python314Packages.pepit
- python314Packages.picos
- python315Packages.cvxopt
- python315Packages.picos
- sage
- sageWithDoc
