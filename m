From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Sat, 09 Nov 2019 18:55:28 +0000
Message-ID: <73064.c552127173@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#issuecomment-552127173
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the things I liked about nixos was manual migration could usually be handled in nixos. but since this involves user settings, I don't think there's much we can do aside from users having to figure this out. Though as @alyssais mentioned, having a release note isn't going to help people using unstable.

I'm not sure what to do for unstable users... The only thing better I can think of is opening an issue with these details. We lack a way to give `News` items to unstable users, so we could at least make it simple for them from searching on github.

I can think of a bunch of more ugly options, but I don't think I would want to request someone to actually pursue them. As this stands, we lack a way to support unstable users in this way, so likely they're familiar with traversing github :smile: 

###### Issue title could be something like
```
jellyfin>=10.4.1 update requires manual intervention
```
