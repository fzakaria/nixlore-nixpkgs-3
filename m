From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Sat, 18 Apr 2026 12:14:41 +0000
Message-ID: <511134.c4273618266@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#issuecomment-4273618266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260418121441.ip6XHTeVxl7u-9qtiO717QC0OdZ_xO2RRKhMN43BoO4@z>

Upstream currently has a bug where spawning child processes could hang indefinitely. This seems to be happening on Darwin with sandbox enabled. Until https://github.com/luau-lang/lute/pull/996 makes its way into an upstream release Darwin will have to build with sandbox disabled (or disable checkPhase).

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511134`
Commit: [`d5035b885e91b40196783cb99f9e19756eb4e35d`](https://github.com/NixOS/nixpkgs/commit/d5035b885e91b40196783cb99f9e19756eb4e35d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5035b885e91b40196783cb99f9e19756eb4e35d..pull/511134/head))
Merge: [`3698b1822e567f8f352acb9c6ab05b4ac301fac2`](https://github.com/NixOS/nixpkgs/commit/3698b1822e567f8f352acb9c6ab05b4ac301fac2)

Logs: https://github.com/b5e596/nixpkgs-review-gha/actions/runs/24604212252

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lute

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lute

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- lute
