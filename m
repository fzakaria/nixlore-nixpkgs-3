From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] gnome3.tracker: 2.1.6 -> 2.1.8
Date: Thu, 18 Apr 2019 09:07:43 +0000
Message-ID: <59788.c484418663@nixpkgs.nixlore.dev>
In-Reply-To: <59788@nixpkgs.nixlore.dev>
References: <59788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59788#issuecomment-484418663
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I built and tested it and the problem has indeed vanished. Tracker is happily indexing my files at the moment. However, there are definitely still a lot of things broken. But LGTM this particular PR.

Thanks a lot for testing :+1: 

> There do still seem to be some issues with some certain services in Gnome. But lets open new issues for those. Especially the Characters Service still crashes though I'm not sure what its purpose is

I've never used it so it's on my list to check if that issue is present on master as well.


> Also, Gnome Music Instantly crashes when you try to play any song after a second of audio

The issue with `gnome-music` also seems to be an upstream issue
* https://gitlab.gnome.org/GNOME/gnome-music/issues/244
