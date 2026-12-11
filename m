From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Fri, 11 Dec 2026 16:45:02 +0000
Message-ID: <581972.c7627634605@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-7627634605
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211164502.cTxPrjE1nSX6LKFQ8PYZMKXCfcnvL1igKhZGRkNb3JA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972`
Commit: `df806a00fa043e85c29371d0db880d4ed14a9ef3`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- opengsd

The current master Rust setup disables vendored libgit2. This run found that the native engine lacked a system `libgit2` dependency. The dependency fix is under validation.

Assisted-by: Codex (gpt-6.1-sol)
