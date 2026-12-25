From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leancrypto: fix cross compilation
Date: Fri, 25 Dec 2026 06:29:10 +0000
Message-ID: <607043.c8058436293@nixpkgs.nixlore.dev>
In-Reply-To: <607043@nixpkgs.nixlore.dev>
References: <607043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607043#issuecomment-8058436293
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some conditioning we could avoid non-cross rebuilds and fix it on master already (relatively easily, I think).  But I'm not sure how much people care about this.
