From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 11:36:09 +0000
Message-ID: <6342.c74414031@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74414031
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some more nitpicking:
> "microscheme - Fix avr-gcc url which has changed." has little to do with microscheme. Please drop "microscheme" from that commit message.

Ok.

> Please add a comment why you're using git (HEAD?) instead of tarball. Tarballs (or releases really) are generally preferred (obviously).

Ok.

> Don't forget to update the microscheme expression to not pull in the whole nix package set (pkgs). Just add vim as input.

Yes, I thought I did but realized I did not get it right the first time.
Now I do.
