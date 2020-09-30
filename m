From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 30 Sep 2020 01:39:53 +0000
Message-ID: <43795.c701108479@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-701108479
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid [OSX does not support statically linked binaries](https://developer.apple.com/library/archive/qa/qa1118/_index.html).

> **Apple does not support statically linked binaries on Mac OS X.**
> A statically linked binary assumes binary compatibility at the kernel system call interface, and we do not make any guarantees on that front.
