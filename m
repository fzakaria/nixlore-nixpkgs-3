From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 24 Mar 2020 18:05:31 +0000
Message-ID: <78648.c603415832@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-603415832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it would be a good idea to have an improved feature, but I think the scope of the PR was to be /etc/skel support in NixOS.
> 
> I don't think we need `/etc/skel` support in NixOS. Rather, what we want is a way to initialize home directories. But we don't have to copy the non-declarative mechanisms of other Linux distributions for that.

I see, I think that sounds reasonable. And your edit for a per-user option intrigues me.
