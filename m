From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 24 Sep 2017 23:40:00 +0000
Message-ID: <29290.c331748063@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331748063
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for chiming in! 

Lightdm got my hopes up because it didn't freeze like GDM and SLiM, but still didn't launch Gnome or XMonad. I was also able to use ctrl-alt-1, surely able to just being able to use the keyboard/touchpad in general, although it just gave me a black screen with no TTY prompt. Ctrl-alt-7 didn't bring me out of it as well. 

Here's the journalctl dump from that: https://gist.github.com/Sophia-Gold/71858c4a6f15ab37d1c285ffa047c3ba. It doesn't have that xauth error, although does still complain about PackageKit (I haven't tried disabling it yet).

I should also probably mention the 16.09 build I'm able to boot into _does_ use GDM (I'm not sure how to check the version to see if it changed with the NixOS upgrade since I don't have it installed in systemPackages).
