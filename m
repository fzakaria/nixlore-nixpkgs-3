From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libocsync.so.0 not found after Owncloud client upgrade.
Date: Wed, 11 May 2016 20:28:12 +0000
Message-ID: <15130.c218579958@nixpkgs.nixlore.dev>
In-Reply-To: <15130@nixpkgs.nixlore.dev>
References: <15130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15130#issuecomment-218579958
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it worked :)

It seems like it was added with the initial commit of the package. I guess the package build fine beforehand without the additional configurePhase configuration.

 I think a PR to uncomment it would make sense to get it back into working state right now but
the build options might be worth to take a second look into. Isn't the owncloud client already completely ported over to qt5 for instance?
