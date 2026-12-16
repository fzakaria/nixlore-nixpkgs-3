From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.3.1 -> 3.3.2
Date: Wed, 16 Dec 2026 20:01:32 +0000
Message-ID: <603284.c7783957012@nixpkgs.nixlore.dev>
In-Reply-To: <603284@nixpkgs.nixlore.dev>
References: <603284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603284#issuecomment-7783957012
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f69e9dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f69e9dd3a835f490ecfe1c2a41b936d5c637113c))

Command: `nixpkgs-review pr 603284 --tests`
Commit: [`cc93e66cef4e61df5bcb3e1ff25efbd39fafe3d6`](https://github.com/NixOS/nixpkgs/commit/cc93e66cef4e61df5bcb3e1ff25efbd39fafe3d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc93e66cef4e61df5bcb3e1ff25efbd39fafe3d6..pull/603284/head))
Merge: [`53e78fd0b6e22af2148f305a26f43b872a4685eb`](https://github.com/NixOS/nixpkgs/commit/53e78fd0b6e22af2148f305a26f43b872a4685eb)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/49889055389/attempts/1

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- intel-oneapi-toolkit
- intel-oneapi-toolkit.tests.c-compile
- intel-oneapi-toolkit.tests.headers-available
- intel-oneapi-toolkit.tests.openmp-compile
- intel-oneapi-toolkit.tests.sycl-compile
- intel-oneapi-toolkit.tests.mkl-libs
- intel-oneapi-toolkit.tests.all-binaries-run
- llama-cpp-sycl

  :white_check_mark: 2 tests built:

- eudev.tests.pkg-config
- llama-cpp-sycl.tests.nixos

  :white_check_mark: 5 packages built:

- eudev
- elogind
- gardendevd
- flrig
- ardopc

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- eudev.tests.pkg-config

  :white_check_mark: 5 packages built:

- eudev
- elogind
- gardendevd
- flrig
- ardopc
