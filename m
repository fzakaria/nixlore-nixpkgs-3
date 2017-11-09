From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 09 Nov 2017 11:16:14 +0000
Message-ID: <31150.c343124348@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-343124348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ugly work-around is to append `#.tar.gz` to the url. Or add a different `unpackCmdHooks+=(_defaultUnpack)`. I don't know why this happens only in a sandbox though. Introducing a `fetchCrate` might be probably the best idea.
