From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Thu, 18 Jul 2019 05:30:48 +0000
Message-ID: <64408.c512670714@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#issuecomment-512670714
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to using nativeBuildInputs.  It still builds and runs.

The pxt files are the sound effects.  If some are missing, then it just won't play that sound effect (that is, it will be silent).  So, missing some would be innocuous.  I've played the game and haven't noticed anything missing.  So, it seems to be working.  I'm not sure how to be certain if sound effect 8 is used.  That is, at worst it will cause some sound effects to be missing, but likely it is working as intended.
