From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.4.x & 7.6.x & possibly older are broken wrt static compilation
Date: Fri, 11 Jan 2013 20:46:53 +0000
Message-ID: <249.c12162705@nixpkgs.nixlore.dev>
In-Reply-To: <249@nixpkgs.nixlore.dev>
References: <249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249#issuecomment-12162705
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized this later poking around.  I tried enabling static on a few packages and, since it's gmp, it wanted to recompile the world.  I also realized that by compiling in gmp, I'd have to change my license.  So nevermind.  we should close this.
