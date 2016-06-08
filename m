From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piqi-ocaml: 0.7.4 -> 0.7.5
Date: Wed, 08 Jun 2016 11:34:57 +0000
Message-ID: <16062.c224563404@nixpkgs.nixlore.dev>
In-Reply-To: <16062@nixpkgs.nixlore.dev>
References: <16062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16062#issuecomment-224563404
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Thanks! I actually have these in a local tree, but since I did the bump trying to see if it would fix another issue with the package, and it didn't, I hadn't gotten around to sending a PR. Specifically, in botht the previous version of the package and this one, `piqilib.cma` is missing, causing issues with bytecode linking.

P.S. github doesn't seem to have PMs, but are you working on anything related to bumping the Jane Street libraries to 113.33.03? This is a bigger change than usual for them b/c it swaps build rules and switches to extension points. I've got some hacky stuff working at https://github.com/maurer/nixlocal/tree/master/pkgs/ocaml if you're interested in trying to test it for nixpkgs breakage and similar, otherwise it might be a couple weeks before I find the time to get it cleaned up and PR'd to nixpkgs.
