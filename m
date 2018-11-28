From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Writes stall using LUKS on Atom 3xxx Processor
Date: Wed, 28 Nov 2018 20:29:45 +0000
Message-ID: <40282.c442593596@nixpkgs.nixlore.dev>
In-Reply-To: <40282@nixpkgs.nixlore.dev>
References: <40282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40282#issuecomment-442593596
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that the very same procedure does not happen on a current Ubuntu 18.04 LiveCD (`ubuntu-18.04.1-live-server-amd64.iso`) with a 4.15.0-29-generic kernel.

The kernel config that was found in /boot can be seen at https://gist.github.com/andir/c9f3fd32675179ef60dd9e0ba9512a66.
