From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: waytator
Date: Mon, 28 Dec 2026 08:25:03 +0000
Message-ID: <607771.c8144196814@nixpkgs.nixlore.dev>
In-Reply-To: <607771@nixpkgs.nixlore.dev>
References: <607771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607771#issuecomment-8144196814
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228082503.xnjYHDz8K8aPRAI1caCe1L_90N1GRGJHLAhDCvsFY2g@z>

Hey, thanks for the issue!

This was a gifski problem, and it seems like https://github.com/NixOS/nixpkgs/pull/607770 fixed this already.

If you're on unstable, you'll have to wait or use an override like `waytator.override { gifski = <your_nixpkgs_master_input>.gifski; }`.

feel free to close this issue if that helped you.
