From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DEs probably shouldn't link `/share`
Date: Wed, 26 Sep 2018 20:41:21 +0000
Message-ID: <47173.c424862492@nixpkgs.nixlore.dev>
In-Reply-To: <47173@nixpkgs.nixlore.dev>
References: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173#issuecomment-424862492
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think we should have modules for stuff that *is* global state, regardless of whether we like it or not. At the moment we're just hackily handling it elsewhere.

One thing I don't like about this whole situation is that it's done with nixos modules so we end up with differences to what gets installed if you use `nix-env`. But that's another kettle of fish.
