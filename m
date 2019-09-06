From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: passwordless admin for wheel with polkit
Date: Fri, 06 Sep 2019 22:17:14 +0000
Message-ID: <68218.c529032404@nixpkgs.nixlore.dev>
In-Reply-To: <68218@nixpkgs.nixlore.dev>
References: <68218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68218#issuecomment-529032404
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks alright, definitely annoying to do this everytime!
>
> I think almost everyone wants this on, but there may be some cases where you don't. Maybe we need a polkit.passwordlessWheel option or something similar.

Glad we share this :smile: I think it would be in line with the nixos style things for there to be an option for this. Will add.

> I bet there are more polkit rules out there for other things as well.

I did some scraping in vms (opensuse, ubuntu, fedora.) and package sources. I was mostly trying to figure what ubuntu has done to get this because they're most known for it. Couldn't figure it out though, it seems they have separate users for cups with the help of some patches.
