From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some `lib` helpers
Date: Fri, 25 Aug 2017 20:50:56 +0000
Message-ID: <28574.c325031430@nixpkgs.nixlore.dev>
In-Reply-To: <28574@nixpkgs.nixlore.dev>
References: <28574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28574#issuecomment-325031430
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why rename `deepSeq` rather than just inheriting it (which we already seem to do from trivial.nix)? It's a common enough name and will be familiar to anyone coming from Haskell, which is likely the only place someone would have even seen `seq`-like operations before.

I definitely like the `oneOf` type! The others I don't have much of an opinion on.
