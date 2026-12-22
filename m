From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rustPlatform.buildRustPackage: export RUST_LOG only when logLevel is set
Date: Tue, 22 Dec 2026 19:44:27 +0000
Message-ID: <605959.c7965172137@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959#issuecomment-7965172137
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These results are from the PR's commits replayed onto `master` at 954e7961edd8.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --tests --package cert-x-gen --package zeroclaw --package notmuch-mailmover --package marmite --package rust-parallel --package hawkeye --package flutter_rust_bridge_codegen --package bear`
Commit: `0a0255d6022bf3ddf0ea207c99b2ef601d6e7c04`

---
### `x86_64-linux`

  ✅ 8 packages built:

- marmite
- flutter_rust_bridge_codegen
- hawkeye
- rust-parallel
- bear
- cert-x-gen
- zeroclaw
- notmuch-mailmover
