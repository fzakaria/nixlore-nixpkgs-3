From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Wed, 20 Sep 2017 18:05:05 +0000
Message-ID: <29569.c330933335@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-330933335
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nothing fancy there. Just a dramatic 
`dhcp: No interfaces found` (more or less). It is known that ethernet is not yet available in mainline kernel but it should work thanks to uboot (from what I understood).
Still what bothers me is that OP One and PC are basically the same (besides RAM) so I'm wondering what I'm doing wrong here.

But thanks anyway!
