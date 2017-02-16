From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.25 problems
Date: Thu, 16 Feb 2017 21:39:51 +0000
Message-ID: <22874.c280469767@nixpkgs.nixlore.dev>
In-Reply-To: <22874@nixpkgs.nixlore.dev>
References: <22874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22874#issuecomment-280469767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, now I found python [has already patched it](http://bugs.python.org/issue29157) upstream but not released yet, at least not yet for 2.7.

I suspect some other packages might also be doing the same mistake.  In particular, I've seen:
> Error in GnuTLS initialization: Failed to acquire random data.
