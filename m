From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Sun, 20 Dec 2026 21:50:41 +0000
Message-ID: <593389.c7895236917@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#issuecomment-7895236917
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 593389`
Commit: [`0499e009c586eeeaacd063f5071c6427d395af23`](https://github.com/NixOS/nixpkgs/commit/0499e009c586eeeaacd063f5071c6427d395af23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0499e009c586eeeaacd063f5071c6427d395af23..pull/593389/head))
Merge: [`3717e57665a06f794c9b15ad584460ad7ac00398`](https://github.com/NixOS/nixpkgs/commit/3717e57665a06f794c9b15ad584460ad7ac00398)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/50683010305/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- comet-gog_heroic
:x: 2 packages failed to build:

- heroic-unwrapped
- heroic
:white_check_mark: 1 package built:

- comet-gog

---
### `aarch64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- comet-gog_heroic
:x: 2 packages failed to build:

- heroic-unwrapped
- heroic
:white_check_mark: 1 package built:

- comet-gog

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- comet-gog_heroic
:white_check_mark: 2 packages built:

- comet-gog
- heroic (heroic-unwrapped)
