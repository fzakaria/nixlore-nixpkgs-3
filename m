From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.secretstorage: 2.3.1 -> 3.1.0
Date: Wed, 12 Dec 2018 15:39:44 +0000
Message-ID: <51904.c446632133@nixpkgs.nixlore.dev>
In-Reply-To: <51904@nixpkgs.nixlore.dev>
References: <51904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51904#issuecomment-446632133
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I've corrected https://github.com/NixOS/nixpkgs/pull/51904#discussion_r241008381
Also noticed that jeepney didn't have a license so i added that.

So here's the things I've done to test:
* Ran `nix-review` successfully (unrelated cached failures ignored)
* Tested examples for jeepney in a running session with dbus

And did what I was here to do in the first place, which was to make `pgcli` execute successfully :+1:
