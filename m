From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 17:15:38 +0000
Message-ID: <53300.c452776239@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-452776239
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have build them all locally, I had to create a `unsafeBuildOpenRAMod` that disables checking for 4 mods that fail with errors when testing the maps, but seem to work without error when just playing the game, as as tested by @fusion809.

Some mods need unfree assets to be installed, so instead of letting them crash with an error message or letting them ask to look for the installation media of the original games, I have added an error message stating that they need those assets with a link for more information.
