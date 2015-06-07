From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Sun, 07 Jun 2015 23:45:37 +0000
Message-ID: <7220.c109814492@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-109814492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fare yes and no. 

Yes - because I agree, it is up to the maintainers to provide this option.
No - because not all the maintainers would be eager to do this and here is exactly where Nix comes to the scene as it gives a really nice and simple way of enabling extra security for every user. 

Of course this can break the build, slow the app. down, and bring other side effects. However, isn't it what UNIX-way philosophy is about? To bring people freedom of choice! ;-) (and such an option, even if it will bring to some problems/side effects => will help to identify these problems making at least one step closer to fix these problems.. otherwise how would it be possible to fix the problems without knowing what are the problems?!)

Why to wait until the maintainers will add an option to harden the packages? Why not to leverage Nix with its nice and easy options/flags for that? And then, I have no doubt the maintainers will be eager to see the results, coop to help fixing the side effects, etc...

Why to sit and wait? Security does not wait :-)

Just to bring up an example: Before all these "hardened-talks", NixOS had most of important Net-Faced services (postfix, nginx, ...) not hardened at all ! And me, as an "advanced-user" if I can say, noticed that and got scared. This is why it is not a really good idea to wait for the maintainers.
