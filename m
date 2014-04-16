From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Wed, 16 Apr 2014 20:01:57 +0000
Message-ID: <2294.c40645123@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-40645123
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles well, I can't see a particularly good reason for fay-base and fay being different entities to begin with. I kinda understand the idea behind moving fay-jquery and other non-essential stuff to a different hackage package but not these two, maybe @bergmark will shed some light on this (we're summoning him here, is that correct? :) ).

I think for now I'll just wrap fay into a new hackage project and nix it in my dev environment like this.
