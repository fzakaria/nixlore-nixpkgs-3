From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Wed, 27 Jan 2016 13:41:07 +0000
Message-ID: <11597.c175632655@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-175632655
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat  This one can be merged ;)

Next broken things:  qtbase (via postgres's libpq and iodbc), and packages which contain only manpages (stdmanpage) -- but haven't any ideas how to fix them.

Any other packages which I can to fix/test to make whole closure-size merged?
