From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideCabal calls nest in an unexpected way
Date: Thu, 09 Feb 2017 16:19:20 +0000
Message-ID: <9871.c278691282@nixpkgs.nixlore.dev>
In-Reply-To: <9871@nixpkgs.nixlore.dev>
References: <9871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9871#issuecomment-278691282
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement @domenkozar's proposed fix, but I ended up with an infinite recursion: 8f3d1659ccb0a77110ff0feba38c86139212aff4

I have to walk away from this for a moment (also, recursion in nixpkgs can be intense, so not sure I'm in the right headspace)... hopefully this helps further discussion until I get back to it.
