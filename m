From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 12:36:27 +0000
Message-ID: <73443.c554997485@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554997485
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I guess you and me typing the last comment nearly concurrently :) and I learned from you yet another new thing about github's inline code feature :D

and yes I'm currently working on `hadui/nix` branch to bring support for projects in all nix/cabal/stack formats, and use nix to get rid of the pain a user has to suffer from building ghc from source by him/her self, (though the build takes an hour, a sure-fire with expectable result is so much better than to be failed every half hour by dependency issues in building ghc), and nix is really amazing in this regard, and learning nix is also a pleasure for me.

speaking of Hadui, it's rather new and I'm open to all kind of collaborations around it, actually I'd like a more public oriented home for it (than under my personal name), before considering to publish it to hackage, you have suggestions about this?

and I'll be really glad if you are interested to be a maintainer together with me, it won't bear a growing feature set so I expect the burden of maintenance should be mild.

I live in mainland China, and recently VPNs are banned hard, google/facebook/twitter etc work occasionally even with VPN, fortunately gitlab/github/gitter are banned softer recent days so I can use these more time in a day than not at all.
