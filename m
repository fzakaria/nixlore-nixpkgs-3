From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod --help doesn't work
Date: Tue, 03 Feb 2015 11:49:30 +0000
Message-ID: <6104.c72637691@nixpkgs.nixlore.dev>
In-Reply-To: <6104@nixpkgs.nixlore.dev>
References: <6104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6104#issuecomment-72637691
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've read both guides, but I have only a rudimentary understanding of nix. The documentation mentions environments created through ghcWithPackages in ~/.nixpkgs but it doesn't say anything about per project default.nix files which I use[1], and I don't have a good enough understanding of nix to get it on my own. Is it the case that with haskellng I should just have a global haskell environment for all (most) haskell projects created through  ghcWithPackages in ~/.nixpkgs/config.nix and possibly different such environments installed into different profiles for quick changing if some project conflicts with the default environment (i.e. if I need to use a different version of some package) ?  

[1] based on this: https://ocharles.org.uk/blog/posts/2014-02-04-how-i-develop-with-nixos.html
