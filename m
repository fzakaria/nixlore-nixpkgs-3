From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Mon, 31 Aug 2015 14:57:31 +0000
Message-ID: <9538.c136397633@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136397633
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfoxfranke, it is true that this possibility exists. Personally, I'm not sure whether it's a common mistake, i.e. I have no empiric data that suggests in either direction whether newbies make or don't make that mistake. It's conceivable that it happens, but it's also true that most newbies don't know the `haskellPackages` set exists until they've learned that from some blog post or the manual -- which hopefully also covers the proper use of `ghcWithPackages`. As far as I am concerned, I'd be willing to take the risk and merge this PR.
