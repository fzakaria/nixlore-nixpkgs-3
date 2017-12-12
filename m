From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee not working with Steam?
Date: Tue, 12 Dec 2017 20:38:16 +0000
Message-ID: <32550.c351186738@nixpkgs.nixlore.dev>
In-Reply-To: <32550@nixpkgs.nixlore.dev>
References: <32550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32550#issuecomment-351186738
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd tried to enable it by adding `steam.primus = true;` to my Nixpkgs config, but I think that's an outdated way of doing things. It caused the `steam` package to get rebuilt, but I'm not really sure it did what I wanted.

I've tried running `steam` with both `optirun` and `primusrun`, and got the same results both times.

The selective method is a good idea; the game I've mentioned in this ticket is not one that really requires 3D acceleration. I'll give this other stuff a try when I get home.
