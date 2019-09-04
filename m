From: "emmanuelthome" <emmanuelthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Wed, 04 Sep 2019 14:53:31 +0000
Message-ID: <45299.c527937782@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-527937782
X-GitHub-Login: emmanuelthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Sorry I haven't touched gf2x for a (long) while.

I understand you followed the path of using released gf2x-1.2 + cherry-picking some patches.
Which ones exactly ?

Do you have a test procedure to validate a new tarball of gf2x, so as to see if it fixes the problems you encounter ?

In the git version, I really don't see how mul2t.c could be compiled in if you passed --disable-hardware-specific-code ; FWIW it's spelled without an s, but I assume that was just a typo in your comment.
