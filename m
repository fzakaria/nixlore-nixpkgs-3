From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python-cryptography to 1.0.
Date: Sun, 16 Aug 2015 11:43:06 +0000
Message-ID: <9274.c131530662@nixpkgs.nixlore.dev>
In-Reply-To: <9274@nixpkgs.nixlore.dev>
References: <9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9274#issuecomment-131530662
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also note that I think you'll find if you only add those things to buildInputs, openssl (for instance), will fail.  I think they need to be propagatedBuildInputs.

That said, I am spectacularly ignorant about much of this stuff---I'm no python guy, and I'm a pretty mediocre nix guy to boot.  I just want to be able to 'nix-env -i borg'.  I'm only taking on all this other stuff in service of getting that working.  If someone more conversant and literate about this stuff is willing to take it on, I would be quite happy to step aside; this was not how I anticipated spending my weekend.
