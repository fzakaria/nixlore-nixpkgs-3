From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Haskell fixes
Date: Mon, 11 Aug 2014 19:34:14 +0000
Message-ID: <3533.c51829055@nixpkgs.nixlore.dev>
In-Reply-To: <3533@nixpkgs.nixlore.dev>
References: <3533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3533#issuecomment-51829055
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I ran hackage4nix, you can see it in my opening post. The way I did all these was to fix up default.nix and then nix-build it but that clearly doesn't catch packages which break due to the update, is there a better way?

I'll see which commits you merged and see if I can get the remainder not break everything else. I'll make a separate PR when I have something.
