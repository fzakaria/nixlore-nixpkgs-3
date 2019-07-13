From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Sat, 13 Jul 2019 22:59:18 +0000
Message-ID: <64408.c511159619@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#issuecomment-511159619
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the package should be completely working now.

mmahut:

* the game assets are now included in share
* the license is changed to be gpl3, unfreeRedistributable to account for having the assets
* instead of a wrapper, I sed $out into the binary
  * the assets are released with the binary version, so this seems reasonable to me
* music plays at the correct speed

aanderse:

The game assets are redistributable.
https://www.cavestory.org/forums/threads/cave-story-freeware-license.13817/
Note that this is Cave Story, not to be confused with Cave Story+, which is fully proprietary and non-redistributable.
