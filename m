From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 19:00:14 +0000
Message-ID: <79864.c587664388@nixpkgs.nixlore.dev>
In-Reply-To: <79864@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-587664388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://savannah.gnu.org/bugs/?func=detailitem&item_id=52475 suggests we should be able to build with sundials 3.1.0 at least with d94876e7a0aa - which would allow us to switch over to the (still existing) sundials_3 derivation.

@flokli this thread (https://savannah.gnu.org/bugs/?func=detailitem&item_id=52475 ) is from 13 March 2019 - meaning octave 5.2.0 should include the linked patch http://hg.savannah.gnu.org/hgweb/octave/rev/d94876e7a0aa .

> I don't see a bug report for latest sundials version, and if it doesn't work with that, would encourage to open one.

You are totally right, I've submitted the following bug report on octave's end: https://savannah.gnu.org/bugs/index.php?57854
