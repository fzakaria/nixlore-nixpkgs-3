From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: disable tests failing on darwin
Date: Wed, 23 Dec 2026 09:04:56 +0000
Message-ID: <603184.r6476243402@nixpkgs.nixlore.dev>
In-Reply-To: <603184@nixpkgs.nixlore.dev>
References: <603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603184#pullrequestreview-6476243402
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The new commit disables the three timeout tests that @naderhaj reported, only on Darwin. Linux derivations do not change (0 rebuilds, drvPath same as the base). nixpkgs-review passes on x86_64-linux. I did not build on Darwin locally; aarch64-darwin evaluates.

Reviewed-by: otavio <otavio@users.noreply.github.com>
