From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Wed, 03 Feb 2016 12:20:58 +0000
Message-ID: <12724.c179193650@nixpkgs.nixlore.dev>
In-Reply-To: <12724@nixpkgs.nixlore.dev>
References: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724#issuecomment-179193650
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra ping, what do you think? tl;dr: I don't see a simple way to do this in activation script because not only `systemd` can be a dependency -- it can be done but would be too complex in my opinion for too little gain. Also doing this in Nix should update hwdb database without a reboot, so if we resolve #12790 it would be reloaded automatically on switch, which sounds very nice to have.
