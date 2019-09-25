From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.0.29 -> 1.1.1
Date: Wed, 25 Sep 2019 05:47:16 +0000
Message-ID: <69376.c534863377@nixpkgs.nixlore.dev>
In-Reply-To: <69376@nixpkgs.nixlore.dev>
References: <69376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69376#issuecomment-534863377
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I had a little time to look into the rpm itself. It seems like the thing is under LGPL 2.1, so at least from that angle archiving the rpm somewhere should be fine. What do we think of trust in the case of hosting it in some arbitrary github repo? The rpm is unfortunately not signed, nor are there any checksums published as far as I can see, so it would be hard to establish trust.

AUR does epsons site. Debian seems to have an own repo where they manually merge in changes from upstream, but debian also has a different contribution model. I'd think with nixos we should prefer the original source, but here of course the trade-off would be maintenance effort.

@furrycatherder; As the maintainer, what do you think (I just now realized you are ma9e)?
