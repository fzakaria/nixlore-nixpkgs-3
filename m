From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required NixOS packages to build wine from source
Date: Thu, 10 Nov 2016 23:32:00 +0000
Message-ID: <20283.c259839241@nixpkgs.nixlore.dev>
In-Reply-To: <20283@nixpkgs.nixlore.dev>
References: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283#issuecomment-259839241
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added them to configuration.nix

OK, I did not know that. :) Is there a wiki page where I can read more
about how to go about setting this up?

Thanks,

Mikael

Jörg Thalheim notifications@github.com writes:

> How did you add xorg.libX11 and libx86? Usually it is required to use
> a nix-shell to get the development version including headers of a
> package.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
