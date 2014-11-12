From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stumpwm: update and refactoring
Date: Wed, 12 Nov 2014 18:47:53 +0000
Message-ID: <4387.c62769706@nixpkgs.nixlore.dev>
In-Reply-To: <4387@nixpkgs.nixlore.dev>
References: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387#issuecomment-62769706
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 
It builds just fine now. Thanks! 

As soon as I load a module, though, I get a lot errors telling me that `XLIB constants` are being redefined. Those errors disappear when I remove every `(load-module ...)` calls from my `.stumpwmrc`. Do you have any idea what that could be?
