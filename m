From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: guix
Date: Sat, 20 Aug 2022 07:49:46 +0000
Message-ID: <75669.c1221252737@nixpkgs.nixlore.dev>
In-Reply-To: <75669@nixpkgs.nixlore.dev>
References: <75669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75669#issuecomment-1221252737
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres Probably not a good idea finally, re-reading the history of this package I see that an upgrade  has been done by @mohe2015  here : https://github.com/NixOS/nixpkgs/pull/150130 and abandonned because "this breaks things in subtle ways". 

Unfortunately I can't remember any more what broke exactly. It may be possible that you need to fix like one line in the bash activation script or so and then everything is working fine. If somebody throughougly tests this and it's working it's probably fine. Feel free to base it off my commits (please keep me and others that authored that code as co-author then)
