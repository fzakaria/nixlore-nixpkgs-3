From: "AlexSKaye" <AlexSKaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing XTest headers needed for package build
Date: Mon, 20 Apr 2015 17:32:30 +0000
Message-ID: <7475.c94517488@nixpkgs.nixlore.dev>
In-Reply-To: <7475@nixpkgs.nixlore.dev>
References: <7475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7475#issuecomment-94517488
X-GitHub-Login: AlexSKaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. Forgot to mention I had that in buildInputs as well. No dice. Looking in the nix store I see it though.

> $ ls /nix/store/lcxjy9i9kmkn7i5miih2dvdsn7k1pfyg-libXtst-1.2.2/include/X11/extensions/
> record.h  XTest.h

Maybe something peculiar in the build scripts. I'm not particularly familiar with them, so I'll have to do some investigating. Thanks anyway.
