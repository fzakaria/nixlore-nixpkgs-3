From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vde2: fix build with latest openssl
Date: Mon, 24 Feb 2020 23:35:13 +0000
Message-ID: <80986.c590603269@nixpkgs.nixlore.dev>
In-Reply-To: <80986@nixpkgs.nixlore.dev>
References: <80986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80986#issuecomment-590603269
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The project seems to be using wolfssl nowadays: virtualsquare/vde-2@8599321
>
> This hasn't landed yet but might as well pick that patch from upstream (if it applies) instead of another downstream patch?

@andir I'm not really familiar with this package, but I do see it being used in the actual python testing driver. Those sound like major changes, not really great for a stable release even if we're still in BETA.

> Nitpick: While we touch this the new home of the project is https://github.com/virtualsquare/vde-2. Can you update that?

I always fix the nits :+1:
