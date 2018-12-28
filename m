From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dpkg complains about rm missing from path
Date: Fri, 28 Dec 2018 19:06:35 +0000
Message-ID: <52987.c450411117@nixpkgs.nixlore.dev>
In-Reply-To: <52987@nixpkgs.nixlore.dev>
References: <52987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52987#issuecomment-450411117
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion -- that does actually seem helpful.
As this particular package is proprietary, I feared making a native package would be a problem.
Now that you mention it though, it does seem like [other](https://github.com/NixOS/nixpkgs/blob/72128fcd9dc01b06b1acac4aecdded7a773c55f8/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix#L58) [packages](https://github.com/NixOS/nixpkgs/blob/a0dc4854af454e8d16912d1ed0ac6586c2a8c265/pkgs/games/steam/build-runtime.py#L23) pulled this off as well.
I'll look into this route. Thank you!

(If any Chinese NixOS users are reading this and have suggestions on how to deal with Chinese IMEs in NixOS, I'd love to hear them!)
