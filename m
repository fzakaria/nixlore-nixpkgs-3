From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make pulseaudio optional for Qt 5
Date: Wed, 24 Sep 2014 02:31:51 +0000
Message-ID: <4221.c56617735@nixpkgs.nixlore.dev>
In-Reply-To: <4221@nixpkgs.nixlore.dev>
References: <4221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4221#issuecomment-56617735
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling a server does not means that the package containing its executable will not be present on your system; it may be used for other purposes.

Fair game; considering this and the rest of your reply, I will close this issue but will not consider the general situation as fixed but I think a more general discussion is in order. Thanks for pointing that out. I tend to think of the config flags a bit like `USE` on Gentoo, where saying `-pulseaudio` would ensure it never comes close to your system. Then again, I suppose on Gentoo everyone compiles everything themselves so the situation is different.

> As such a modification may lead to a whole new branch of derivations depending on the value of a configuration option, I suggest you to don't push it on NixOS/nixpkgs until you are aware of its entire fallout on hydra, nixos and their users.

I'm aware, just hoping for some kind of middle-ground.

> This approach unfortunately requires a lot of maintainance time which I cannot afford yet 

So much to do so little time!

Thanks for the careful reply.
