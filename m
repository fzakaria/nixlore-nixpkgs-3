From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sat, 14 Feb 2015 23:38:12 +0000
Message-ID: <6342.c74396921@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74396921
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

> name should have a version number. If there is no version number corresponding to the git commit you're building from, use the date of the commit: "microscheme-YYYY-MM-DD".

Ok.

> It's considered better style to not pull in the whole pkgs set, but only the actually needed packages (i.e. 'vim').

Ok.

> There is no such thing as "fullDescription". It's called "longDescription".

Fixed.

> Please wrap overlong lines.

Done.

> Empty maintainers is of little use. Either add yourself or remove the line.

Right.
I added myself to the /lib/maintainers.nix.
