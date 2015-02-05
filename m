From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: nix-build using old cabal version
Date: Thu, 05 Feb 2015 21:13:34 +0000
Message-ID: <6181.c73130011@nixpkgs.nixlore.dev>
In-Reply-To: <6181@nixpkgs.nixlore.dev>
References: <6181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6181#issuecomment-73130011
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like I missread the source when I had a quick look earlier. I guess what was confusing me is that cabal-install is using cabal 1.22 (line 11 in configuration-common.nix).
