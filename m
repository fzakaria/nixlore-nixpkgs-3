From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 17:43:37 +0000
Message-ID: <79864.c587586060@nixpkgs.nixlore.dev>
In-Reply-To: <79864@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-587586060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar it's not me insisting being extremely picky here, but linking old packages to upstream issues ensures we're not stuck with that old version forever, and know where to check for compatibility.

https://savannah.gnu.org/bugs/?func=detailitem&item_id=52475 suggests we should be able to build with sundials 3.1.0 at least with `d94876e7a0aa` - which would allow us to switch over to the (still existing) `sundials_3` derivation.

I don't see a bug report for latest sundials version, and if it doesn't work with that, would encourage to open one.
