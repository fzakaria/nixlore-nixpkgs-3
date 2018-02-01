From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Thu, 01 Feb 2018 13:16:10 +0000
Message-ID: <34459.c362262562@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-362262562
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so nvidia failure may be fixed by simply updating versions.  Unfortunately it appears mapping the descriptions from the download page to our naming (stable/beta/etc.) is beyond me :P.

Particularly, should we use the "long-term" branch for stable, or....?
(related: while short-term is still at 387.34, the archive shows 387.111 has come... which is what Debian uses presently?)

Anyway hopefully the versions make more sense to someone else :).

cc @MP2E @vcunat @andersk can you help putting together an update for the nvidia driver? (cc'ing sampling of folks from recent issues re:4.14 problems and commit history)

Testing with 390.25 (LTS) fixes the build, but not sure if this is right (or how to reasonably trigger evaluation involving all of the hashes).
