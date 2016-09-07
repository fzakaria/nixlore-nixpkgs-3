From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openclonk
Date: Wed, 07 Sep 2016 13:36:37 +0000
Message-ID: <17931.c245282384@nixpkgs.nixlore.dev>
In-Reply-To: <17931@nixpkgs.nixlore.dev>
References: <17931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17931#issuecomment-245282384
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wording [,,,]suggests to me that the soundtrack cannot be distributed independently

@joachifm I think that's intentional. But the license tag should still be limited to software only and should be considered free here.

A couple of examples of what you're getting into if you overreach into assets:
1. Man pages are often copyrighted and limited to the man pages alone. Quite often, you can't print them and sell them as a book for instance.
2. CC often comes with non-commercial attribution similarly limiting the use case. More importantly CCv3 added the broadcast\rebroadcast clause since the laws in the majority of countries require specific allotments for broadcasting. That's to say, CCv2 has an implicit medium restriction much like this soundtrack limits itself to the game alone which means it was unfree for television.
3. Open source free hardware releases schematics (CAD files) and allow you to modify and reprint. However, the parts they embed are often closed components (micro controllers and SoCs). More so, the tools (like the PCB printer and it's property drivers) that produce the board are almost always closed source. In the software world you write a shim but in the hardware world there's no equivalent so there's no concept libre hardware the way libre software works.

Point is, there might be room for a second assetsLicense clause. But using the current license meta tag usage to include assets will be a real headache.

Edit: I just saw how prevalent CC is already in nixpkgs so I guess I'm weeping over spilled milk here... Well, since no one is going to go through all of that and sort things out, that's that I suppose :/
