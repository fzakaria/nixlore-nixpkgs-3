From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Sat, 05 Oct 2019 05:04:16 +0000
Message-ID: <70357.c538616959@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-538616959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think I might need to test this patch a little more if it fixes reloading on switch.
> > It seems that when dbus gets reloaded it isn't a problem now, but I'm not sure if it could still happen.
> 
> Right, it's quite likely the problem is unrelated and I just happened to hit the problems when being on vt1 and didn't see them on vt7. It sure doesn't make any sense that this should fix it (at least when we have specify the getty conflict).
> 
> I'll move the service/gnome-initial stuff out of this PR.

Thanks, that unblocks those changes since we haven't determined this actually fixes things :+1: 
(at least optimally)
