From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 23:35:35 +0000
Message-ID: <50957.c446015748@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-446015748
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure what you mean.
> 
> I mean that if tests are added in a future release, someone has to notice and remember to remove `doCheck = false;`.
> 
> Leaving `doCheck` to its default, `true`, seems to have no negative side-effects, so why change it?

I would hope that our reviewers would be astute to catch that. 
Additionally this is done in many other packages that don't have tests.
