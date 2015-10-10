From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sat, 10 Oct 2015 13:09:10 +0000
Message-ID: <8299.c147087858@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-147087858
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka thank you, tried to follow it before commenting, typo, assumed I tried to do the wrong thing, it is working now.

@abbradar I've tested the patchset with some games (including civ 5), most of them just works, but I had the following problems.

Dota 2: 
1. Text in Hebrew doesn't show in the chat rooms on the main screen, just an empty message.
2. When you point an hero in game, you are suppose to see a box with the player's name, hero name and level, it's empty with this patchset.

Book Of Unwritten Tales: The Critter Chronicles: in the first run, the keyboard didn't work, but I didn't manage to duplicate it.

Trine 2 doesn't work, it is missing libdrm https://github.com/NixOS/nixpkgs/pull/9728.

Every other game I tried just works.
