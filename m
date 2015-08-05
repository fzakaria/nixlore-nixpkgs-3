From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeciv: 2.4.0 -> 2.5.0
Date: Wed, 05 Aug 2015 18:47:17 +0000
Message-ID: <9089.c128105171@nixpkgs.nixlore.dev>
In-Reply-To: <9089@nixpkgs.nixlore.dev>
References: <9089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9089#issuecomment-128105171
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's intentional that now the sdl version depends on gtk2 as well?

Yes, I tried to build without the gtk client, but the configure script does not pass and there is no flag to prevent the lookup for gtk.
