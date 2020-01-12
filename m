From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sun, 12 Jan 2020 20:19:14 +0000
Message-ID: <77501.c573452975@nixpkgs.nixlore.dev>
In-Reply-To: <77501@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#issuecomment-573452975
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That would be a breaking change then, right?
> 
> Yes. The options will be changed to `attrsOf` some time after 20.03 branch-off and `loaOf` will be deleted.
> 
> > I think those are more difficult to span out for one release.
> 
> Given that our maintenance periods overlap only in immediately successive releases, there will be 6 months to fix this warning on stable and 2 months on unstable. I would call that sufficient.

No problem with that :+1:
