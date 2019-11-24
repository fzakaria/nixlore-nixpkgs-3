From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: v243 -> v243.3
Date: Sun, 24 Nov 2019 11:14:47 +0000
Message-ID: <74026.c557878779@nixpkgs.nixlore.dev>
In-Reply-To: <74026@nixpkgs.nixlore.dev>
References: <74026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74026#issuecomment-557878779
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will this include these logind fixes I backported to 243?
> > ```
> > * [NixOS/systemd#33](https://github.com/NixOS/systemd/pull/33)
> > ```
> > 
> > 
> > If not, they're already in 19.09 so we need to be sure those commits are there if we backport.
> 
> Yes! They are included. I based it on the latest version of our v243 branch. I'll make sure it all ends up on the v243 branch on our systemd fork once this lands.

Ah, thanks for clarifying.

Would sufficient QA be overriding systemd.package to this rev and giving it a spin?
