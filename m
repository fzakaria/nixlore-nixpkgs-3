From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn Time is missing runtime dependencies
Date: Sun, 01 May 2016 08:09:49 +0000
Message-ID: <15120.c216024719@nixpkgs.nixlore.dev>
In-Reply-To: <15120@nixpkgs.nixlore.dev>
References: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-216024719
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FATAL error has occurred before: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121357792. This commit is related: https://github.com/bobvanderlinden/nixpkgs/commit/2df53225b0b2aa7aafe28d2682d502b7c4644c45

I can't reproduce that error here anymore and cannot rebuild popcorntime because the sources have moved. The package needs to upgrade to the community edition. I'll try to upgrade the package to 0.4.0-2 and nwjs 0.14.
