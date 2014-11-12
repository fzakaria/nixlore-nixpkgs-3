From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: update and refactoring
Date: Wed, 12 Nov 2014 22:20:40 +0000
Message-ID: <4387.c62805826@nixpkgs.nixlore.dev>
In-Reply-To: <4387@nixpkgs.nixlore.dev>
References: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387#issuecomment-62805826
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c 
> It builds just fine now. Thanks! 

What do I checkout to test?

> As soon as I load a module, though, I get a lot errors telling me that `XLIB constants` are being redefined. Do you have any idea what that could be?

A contrib module, you mean? 

Interesting — I use a manually repo-built StumpWM and don't have this
problem… If you have an expression, I'd try to start with it…
