From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Mon, 29 Jul 2019 10:33:31 +0000
Message-ID: <65449.c515938847@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-515938847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, makes sense to me.
> 
> Should the desktop environments set the GKT option?

At the moment only GNOME should do that since it was designed for that environment.
And I think that's something that should be left up to the user, unless it's documented in that DE that it wants this.


> Oh also, could we maybe put a little more of this reasoning into comments in the file, it can be a little hard to discover these things later otherwise!

Which in particular, I feel like the options descriptions and assertions suffice?
