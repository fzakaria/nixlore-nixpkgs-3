From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] np2kai: init at 0.86rev22
Date: Thu, 04 Jun 2020 15:26:50 +0000
Message-ID: <68328.c638924153@nixpkgs.nixlore.dev>
In-Reply-To: <68328@nixpkgs.nixlore.dev>
References: <68328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68328#issuecomment-638924153
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid you're looking at the current master, which hasn't found its way into a tagged release yet. [Rev22](https://github.com/AZO234/NP2kai/tree/rev.22#build-and-install) still uses all the manual configure & makefile kerfuffle. I'll _gladly_ look into simplifying everything with cmake once a rev23 is released ofc!

Yeah, I have noticed it right after posting it and I have edited my previous post :) It's also fine to keep it like that until rev23.

SDLv1 support makes less sense with nix, since it will never use any system libraries. However supporting it is fine as well, in regard of a more feature complete derivation. Give me some time to test this locally and to try out a few things.
