From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: init latest
Date: Wed, 28 Nov 2018 00:08:18 +0000
Message-ID: <51147.c442267025@nixpkgs.nixlore.dev>
In-Reply-To: <51147@nixpkgs.nixlore.dev>
References: <51147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51147#issuecomment-442267025
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Also are we sure we can just need to override the default conky?
> > Lots of things have changed in the 118 commits since the last release.
> 
> @worldofpeace, Are you suggesting that I just replace the default with the latest `master`? I've been using this version of conky for a few hours now and it is working fine for me, so I'm happy to do that.


Ahh let me rephrase that. 

I was suggesting that they could have added more build options, for example, that we need to make configurable. Also it appears that [darwin support](https://github.com/brndnmtthws/conky/commit/b20d83b747fd074963c605f2177c0b3205b5e8b7) is in the works.
So it's not a straightforward update where we can just override the src.

And that https://github.com/brndnmtthws/conky/compare/v1.10.8...master could be helpful to you, so you can decide what's needed.
