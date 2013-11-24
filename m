From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Sun, 24 Nov 2013 10:36:13 +0000
Message-ID: <386.c29152748@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-29152748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm an idiot. I'm almost sure this issue **is** solved by changes from the linked pull-request (my own, 8 months ago), only these still are **not yet** in master, just in stdenv-updates.

For testing, I recommend to take master and cherry-pick 73b0fa87201d90275e1d28bd0e8a4a6473b27a28 on top. There are likely to be many additional issues on stdenv-updates (but some goodies as well, though).

CC: @wavewave from yesterday's IRC (I hope it isn't an accidental nick match).
