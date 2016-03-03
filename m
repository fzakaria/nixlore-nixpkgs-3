From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Thu, 03 Mar 2016 19:01:30 +0000
Message-ID: <13452.c191914891@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-191914891
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll love some detailed paper about this, of course if you want to spare time for that.

I'd love to have some time to clean it up and actually make
configurable…

And currently there is precisely nothing to write a paper about: this is
all trivial if you have read any of the GNU/Linux boot step-by-step 
walkthroughs (and the Nix manual).

Splitting it and making it configurable not in the NixOS module style,
but in the NixPkgs style may be interesting, but requires some effort.
