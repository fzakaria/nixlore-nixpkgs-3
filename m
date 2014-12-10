From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxWrapper cannot download install_flash_player_11_linux.i386.tar.gz from any mirror
Date: Wed, 10 Dec 2014 10:20:26 +0000
Message-ID: <5275.c66430944@nixpkgs.nixlore.dev>
In-Reply-To: <5275@nixpkgs.nixlore.dev>
References: <5275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5275#issuecomment-66430944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I'm not sure what binaries exactly get to the cache (there are more sources). You can try a dry-run to find if it would download most things or not. Another way is to cherry-pick a flash update (e.g. 8183166846a0) atop the git revision you have, so only flash will need a rebuild.
