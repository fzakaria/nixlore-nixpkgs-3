From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.verilogae: 24.0.2mob-unstable-2026-12-02 -> 24.0.3mob-unstable-2026-12-25
Date: Mon, 28 Dec 2026 21:59:51 +0000
Message-ID: <602911.r6537056239@nixpkgs.nixlore.dev>
In-Reply-To: <602911@nixpkgs.nixlore.dev>
References: <602911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602911#pullrequestreview-6537056239
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64-darwin with nixpkgs-review: python314Packages.verilogae, python315Packages.verilogae and python314Packages.dmt-core build. This also fixes master, where verilogae currently fails because the default LLVM 23 has no matching `llvm23` feature in the pinned rev. python315Packages.dmt-core is skipped because jedi does not support 3.15, unrelated to this change.

Reviewed-by: jasonodoom <jasonodoom@users.noreply.github.com>
