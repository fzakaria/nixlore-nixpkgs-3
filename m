From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable parallel building of GHC on aarch64.
Date: Mon, 15 Oct 2018 03:34:08 +0000
Message-ID: <48446.r164540942@nixpkgs.nixlore.dev>
In-Reply-To: <48446@nixpkgs.nixlore.dev>
References: <48446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48446#pullrequestreview-164540942
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This partially reverts the changes that were inconsequential on non-AArch64 platforms. So this is good in that this won't (shouldn't) cause any change there, thus a net zero sum on non-AArch64. Hopefully this'll help the Haskellers interested in AArch64 fix things for AArch64 :).

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
