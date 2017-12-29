From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mingw_w64 fix to get cross-compilation working again
Date: Fri, 29 Dec 2017 20:11:52 +0000
Message-ID: <33167.c354495019@nixpkgs.nixlore.dev>
In-Reply-To: <33167@nixpkgs.nixlore.dev>
References: <33167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33167#issuecomment-354495019
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnikolic I updated your PR to avoid the binutils changes. The merge commits are so I can directly compare before and after my PR which broke mingw to begin with, which I do in https://hydra.nixos.org/eval/1421871?compare=ericson2314-old-cross-known-good.

As you can see the binutils changes aren't needed (at least back then), and I also added this change to  https://github.com/NixOS/nixpkgs/pull/26805 where I could at least build the compiler.
