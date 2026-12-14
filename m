From: "krtk6160" <krtk6160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] florestad: init at 0.10.0; floresta-cli: init at 0.6.0
Date: Mon, 14 Dec 2026 06:57:11 +0000
Message-ID: <596547.r6325933287@nixpkgs.nixlore.dev>
In-Reply-To: <596547@nixpkgs.nixlore.dev>
References: <596547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596547#pullrequestreview-6325933287
X-GitHub-Login: krtk6160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally on `x86_64-linux` with `nixpkgs-review` and did a quick end-to-end smoke test.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596547`
Commit: `bbe8892fa0c57e6c524cd49ed1ed6734c9fa7d73`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- floresta-cli
- florestad

- Verified `florestad v0.10.0` (493 workspace tests passed) and `floresta-cli 0.6.0` (4 tests passed).
- Started the built `florestad` on `regtest`, queried `getblockchaininfo` and `uptime` with the built `floresta-cli` via cookie auth, and stopped it cleanly with `stop`.
- Checked maintainer entry (`githubId = 83425029`), licenses (`MIT OR Apache-2.0`), and `nixfmt`.

LGTM!

Reviewed-by: krtk6160 <krtk6160@users.noreply.github.com>
