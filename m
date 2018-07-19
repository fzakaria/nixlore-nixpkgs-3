From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrbinutils: 2.30 -> 2.31
Date: Thu, 19 Jul 2018 03:24:15 +0000
Message-ID: <43787.c406142682@nixpkgs.nixlore.dev>
In-Reply-To: <43787@nixpkgs.nixlore.dev>
References: <43787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43787#issuecomment-406142682
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(TIL this derivation is just normal binutils configured to target AVR)

Be wary of bumping to 2.31(.1) too eagerly, folks have been having various serious problems and it's probably best to wait (although can't speak for the users of this package in particular).

If you want to see what I mean, consider trying this branch I made for testing 2.31.1: https://github.com/dtzWill/nixpkgs/tree/feature/binutils-2.31

Don't promise it'll be around forever but "while on the subject" thought I'd share :).

And to be clear I'm seeing a number of failed builds/crashes with that, so be warned.
