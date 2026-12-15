From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: fix CVE-2026-144668
Date: Tue, 15 Dec 2026 07:16:47 +0000
Message-ID: <602236.r6346229971@nixpkgs.nixlore.dev>
In-Reply-To: <602236@nixpkgs.nixlore.dev>
References: <602236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602236#pullrequestreview-6346229971
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215071647.lBcRYoGMwZPwYd-gXKyB-CUdB7Rx_gNtm7rwH7sMFoc@z>

Approved.

Small adjustments to help automated tooling determine that this was patched would be nice, looks fine otherwise.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602236 --tests`
Commit: `af8aa7579a24c08860a0dcfa153789ad6f5f3454`

---
### `aarch64-linux`

  ✅ 1 test built:

- pixelfed.tests.standard

  ✅ 1 package built:

- pixelfed

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
