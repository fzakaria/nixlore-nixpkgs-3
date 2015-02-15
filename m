From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 21:02:42 +0000
Message-ID: <6342.c74436810@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74436810
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it's not needed. Once the wrapProgram is correct, you will see avr-gcc and avrdude correctly listed as runtime dependencies with "nix-store -qR ./result" command.

Ok.

## 

At last, i have something.
I removed the `postInstall` phase and add the `wrapProgram` call inside the `installPhase`...

And indeed, I have exactly what you said.
Thanks.

Cheers,
