From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome 3.22
Date: Thu, 22 Sep 2016 21:14:28 +0000
Message-ID: <17982.c249029853@nixpkgs.nixlore.dev>
In-Reply-To: <17982@nixpkgs.nixlore.dev>
References: <17982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17982#issuecomment-249029853
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou  did you make progress?  3.22 is out since a few days.

I have a branch with most versions updated (some are not picked up by the maintainers script)
and started filing PRs for the base libraries.
#18850 #18849 #18848 maybe others :sleeping: 

`gdm` is probably still causing the most headache, since the last versions already didn't make it into nixpkgs.

I'm still not a member of the organization, but it would be easiest to have a gnome322 branch and a hydra jobset like we had for 3.20 to collaborate on this.

Another thing I was thinking of:
fedora switched to wayland as a default and uses xwayland for the incompatible stuff. Imho it's about time to do the same in nixos (**rootless graphical.target**). If others are interested as well we should try to coordinate our effort to get a first working version asap (since 16.09 is brand new now seems to be a good time). Of course we will have to find someone taking care of kde, I have no idea whats the state of kde and wayland :wink: 
cc @lethalman @jgeerds
