From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl Haskell cross-build: <command line>: can't load .so/.DLL for: libgmp.so
Date: Mon, 18 Mar 2019 04:45:25 +0000
Message-ID: <57757.c473768577@nixpkgs.nixlore.dev>
In-Reply-To: <57757@nixpkgs.nixlore.dev>
References: <57757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57757#issuecomment-473768577
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and I shouldn't forget a plug:

I did most of this stuff on making static Haskell executables for a client, so just in case you need that for work and want commercial support / faster-than-free-time progress (e.g. for getting it into `nixpkgs` proper faster, or to port it to [`haskell.nix`](https://github.com/input-output-hk/haskell.nix/)), I can provide :)

Already [~95% of Stackage executables can be built this way](https://github.com/nh2/static-haskell-nix/issues/4#issuecomment-406838083), so I think we're on a good track.
