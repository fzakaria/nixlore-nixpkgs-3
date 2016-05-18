From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1 -> 1.2.0-20160107
Date: Wed, 18 May 2016 15:08:18 +0000
Message-ID: <15537.c220056886@nixpkgs.nixlore.dev>
In-Reply-To: <15537@nixpkgs.nixlore.dev>
References: <15537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15537#issuecomment-220056886
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR refers to latest master (I believe). This is a slightly older version which at least on arch linux has the correct file `/usr/lib/pkgconfig/freerdp.pc`.

I'm running nox now to test it out.

And now travis is failing with a missing `winpr/wtypes.h` instead. I'll have a look to see if I can sort this out.
