From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sun, 08 Jan 2017 13:40:19 +0000
Message-ID: <21667.c271151815@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271151815
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--strip-unneeded` does sound good to me.  It would be nice to find some reference, e.g. how other distros do that (and why) or more detailed implications of the options, but even so... I suppose we could stage such a change and fixup individual problematic packages later (if any).
