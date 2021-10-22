From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package hnetcdf problem to install
Date: Fri, 22 Oct 2021 01:08:57 +0000
Message-ID: <47876.c949148758@nixpkgs.nixlore.dev>
In-Reply-To: <47876@nixpkgs.nixlore.dev>
References: <47876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47876#issuecomment-949148758
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @pennae on Matrix, this is an old issue and hasn't seen any activity lately.

`hnetcdf` is correctly marked broken now.  If you wanted to use this, I suggest trying to build it and sending a PR fixing any build errors you encounter.  This might also require talking to the upstream maintainer to put a new release together.

I'll go ahead and close it, but if anyone is still eagerly waiting for `hnetcdf` to be fixed, please reply here and we can reopen it.
