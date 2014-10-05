From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: update and refactoring
Date: Sun, 05 Oct 2014 15:55:00 +0000
Message-ID: <4387.c57940532@nixpkgs.nixlore.dev>
In-Reply-To: <4387@nixpkgs.nixlore.dev>
References: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387#issuecomment-57940532
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c 
> 
> > for asking for help next time someone wants to update the package
> 
> Which I did, btw. We have talked two or three weeks ago in #stumpwm. ;)

May be. I was talking about more desperate cases — with threads in the
nix-dev ML.

> > Frankly, there is a more complex question of what Lisp packages we do need for full StumpWM contrib…
> > That's a good question. I will look into it and adjust `stumpwmContrib` accordingly as far as I can. It would be great of course if you could join me. But IIRC you deploy your own script-based solution already, right?

Yes, that's true.

On the other hand, it should be simple enough for me to wrap quicklisp 
packages automatically if you do the testing (i.e. check that it works,
not just builds).
