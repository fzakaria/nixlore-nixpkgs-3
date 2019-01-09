From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 12:37:29 +0000
Message-ID: <53300.c452682094@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-452682094
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can ignore them, because all four of the mods with test failures you flagged, run fine for me, after being built without tests. I've started single player campaigns, created a few units, infiltrated some buildings with my engineers, collected some resources, _etc._,  all without problem, in my efforts to see if they work. 

Beware, if you try testing them yourself, D2 crashes on start up, with an error message complaining of a missing file called `IBM.PAL`, if you do not have the required game assets. If you do have the [appropriate files](https://github.com/OpenRA/d2/wiki) in `~/.openra/Content/d2`, on the other hand, it launches and runs fine.
