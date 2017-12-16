From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to start (on 17.09)
Date: Sat, 16 Dec 2017 00:01:16 +0000
Message-ID: <32687.c352141355@nixpkgs.nixlore.dev>
In-Reply-To: <32687@nixpkgs.nixlore.dev>
References: <32687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32687#issuecomment-352141355
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko thank you! Steam now starts and trying few games all of them appear to be working well so far.

I will go ahead and close this ticket now, thanks again for your help and the fix.

PS. I hacked around empty web views (like the store) by adding `nss` and `nspr` to ` overridePkgs` in https://github.com/NixOS/nixpkgs/blob/15d3d68a5ea819dd82784a9a44cfe26ed5eb74cd/pkgs/games/steam/runtime-wrapped.nix#L83 but I'm not sure if that's the right way to do it. But I suppose that's a different issue.
