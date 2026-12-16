From: "vipinus" <vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] omp: 19.6.1 -> 19.7.0
Date: Wed, 16 Dec 2026 12:08:46 +0000
Message-ID: <603172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603172
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216120846.ywXVQkJUvR237v77rx3fJGwhwRLB5NpRD9Ni-tm1nhk@z>

Updates `omp` from 19.6.1 to 19.7.0.

- `src` hash updated
- `cargoDeps` hash updated
- `node_modules` output hash unchanged (verified by rebuilding the fixed-output derivation)
- existing `postPatch` contexts still match upstream 19.7.0

### Testing

- `nix-build -A omp` built the `src`, `cargoDeps` and `node_modules` fixed-output derivations successfully.

Prepared with AI assistance (DeepSeek agent) at the request of @vipinus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603172
base-commit: 4050be55ab9c4cecbdb2cfa7c216a963e252056b
