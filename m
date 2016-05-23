From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Mon, 23 May 2016 22:14:02 +0000
Message-ID: <15174.c221112002@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-221112002
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to 16.09pre83955.cc41cb3 (Flounder) and this is still not fixed. This commit is _after_ the one @boobiesinc said is working.

During the slow login time the hard drive light is blinking rapidly. Perhaps an icon/ui directory is specified incorrectly and xfce is searching for the files but never finds them.

@boobiesinc can I see your nixos config?
