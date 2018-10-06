From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk222x: init at 2.22.2
Date: Sat, 06 Oct 2018 00:57:46 +0000
Message-ID: <47949.c427533749@nixpkgs.nixlore.dev>
In-Reply-To: <47949@nixpkgs.nixlore.dev>
References: <47949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47949#issuecomment-427533749
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this! It does look okay but besides the version and the hashsum is just a copy of the older branch.

Are you able to verify which of the depending package we be moved to the newer 2.22.x branch?

Depending on that outcome I'd just bump the other expression (or remove it) OR propose writing a generic build expression that we can feed version & hash like we do at many other places.

Last month there was a new security release of the library (https://webkitgtk.org/security/WSA-2018-0007.html) listing a few issues that are only fixed in the 2.22.x branch. It would be nice to have those addressed / fixed :-)
