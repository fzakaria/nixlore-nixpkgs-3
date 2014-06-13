From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Added Kochi substitute Japanese font package
Date: Fri, 13 Jun 2014 03:54:36 +0000
Message-ID: <2871.c45973506@nixpkgs.nixlore.dev>
In-Reply-To: <2871@nixpkgs.nixlore.dev>
References: <2871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2871#issuecomment-45973506
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm back. After a bit of research into the license, it looks to me like the Debian guys have this pretty much figured out (see my link on launchpad, which is actually from the Debian maintainer).

Most of the font is under the "Wadalab" font license, which is MIT style. I added wadalab to the list of licenses, with a link to the license body on Fedora's wiki. The Debian version of the font falls under this license.

The Debian version works fine for me for some programs, such as rxvt-unicode and Gimp, but not for other programs, such as Chrome and Firefox. I have no idea why, so I included a kochi-substitute-naga10 package with the license set to nonfreeRedistributable. The Debian folks have this version in their non-free repository named "ttf-kochi-gothic-naga10" and "ttf-kochi-mincho-naga10".

I'm going to add some more Japanese fonts soon. It looks like there are a number of free ones that have popped up since I started using kochi-substitute years ago.
