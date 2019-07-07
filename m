From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Sun, 07 Jul 2019 17:40:29 +0000
Message-ID: <64408.c509017761@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#issuecomment-509017761
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails for me after installation with:

Yes.  This is intentional as written.  I looked around to see what other tools do.  I found archlinux does this:
https://aur.archlinux.org/cgit/aur.git/tree/nxengine.sh?h=nxengine
So, there's a wrapper script.  It downloads the freeware game, then sets up a directory, and cd's into there.  That way, it will be able to find all of its files, and will be sanely laid out.
I'm also not sure how mixing in the freeware would work legally.
So, I took the more conservative approach.

I can set it up with a script like that one, if so desired.  Then, it would start the game right away, which is convenient.

Please tell me your preference.
