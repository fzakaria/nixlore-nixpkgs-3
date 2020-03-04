From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:20:14 +0000
Message-ID: <81207.c594281846@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594281846
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though that's a little complex given I don't know what the icons are/for

My understanding is that the icons are for Ulauncher search results. 

For example, a search for "duck" might show:
> [Search bar contents: duck]
> [Google icon] Google search for "duck"
> [Wikipedia icon] Wikipedia search for "duck"

My understanding is that Ulauncher provides default icons that can be overwritten by the user. I assume that if Ulauncher updates its default icons, users relying on the default icons should have their icons updated. So yes, `/run/current-system/sw/share/ulauncher/media` does seem like it would make a lot of sense.
