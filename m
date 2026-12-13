From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 15:29:40 +0000
Message-ID: <601889.c7675036348@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#issuecomment-7675036348
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213152940.mkY1YDe4DguxuqL_txEByc_YlMaKWNUcyjJPTqnydBU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 601889`
Commit: [`0674d00e30b0a122149422ffb33f14c065755f89`](https://github.com/NixOS/nixpkgs/commit/0674d00e30b0a122149422ffb33f14c065755f89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0674d00e30b0a122149422ffb33f14c065755f89..pull/601889/head))
Merge: [`57dbbef58bdec5934a38fc97757464a709046a71`](https://github.com/NixOS/nixpkgs/commit/57dbbef58bdec5934a38fc97757464a709046a71)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/49127536382/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- syncthingtray-minimal
- syncthingtray
:white_check_mark: 5 packages built:

- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- kdePackages.qtutilities (qt6Packages.qtutilities)
- qt6Packages.qtforkawesome (kdePackages.qtforkawesome)
- tageditor

---
### `aarch64-linux`
:x: 2 packages failed to build:

- syncthingtray-minimal
- syncthingtray
:white_check_mark: 5 packages built:

- kdePackages.qtutilities (qt6Packages.qtutilities)
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtutilities
- libsForQt5.qtforkawesome
- tageditor

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- syncthingtray
- syncthingtray-minimal
:white_check_mark: 5 packages built:

- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- kdePackages.qtutilities (qt6Packages.qtutilities)
- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- tageditor
