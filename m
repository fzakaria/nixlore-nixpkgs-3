From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 06 Sep 2015 18:17:35 +0000
Message-ID: <9680.c138105360@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-138105360
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known bug, which has always been there (maybe it's not documented, I don't know). KDE behaves really nix-unfriendly in this respect, searching for its daemons on `$PATH`, etc. I heard from @ttuegel he's got some WIP to improve this.
