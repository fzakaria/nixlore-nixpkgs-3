From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 12:29:47 +0000
Message-ID: <43015.c402464853@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402464853
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this particular problem is _not_ about having enough free memory (in the system).  It fails on my idle machine with 16 GiB RAM.

BTW, the Darwin queue is really exploding this week.  If someone knows how to set up an iMac mini, I can add one to Hydra.
