From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc 8.4: update configuration
Date: Mon, 19 Feb 2018 20:55:50 +0000
Message-ID: <35200.c366800696@nixpkgs.nixlore.dev>
In-Reply-To: <35200@nixpkgs.nixlore.dev>
References: <35200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35200#issuecomment-366800696
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, this updates the package set in two ways:

1. The updates to `securemem`, `deepseq-generics` and `funcmp` have been interned (the documentation has a section on how that was done)
2. The trims are in accord with the latest `nh`: https://github.com/deepfire/nh
3. The override DB is published at: https://github.com/deepfire/configuration-ghc-8.4.x

I'm still super-nervous releasing this into the open world, but at least now it has a README, a help system, and most of the pressing, outstanding concerns have been relieved, I believe..
