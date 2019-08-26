From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03: stable nvidia driver doesn't build with kernel 5.2.x (pkgs.linuxPackages_latest)
Date: Mon, 26 Aug 2019 11:58:15 +0000
Message-ID: <67482.c524831993@nixpkgs.nixlore.dev>
In-Reply-To: <67482@nixpkgs.nixlore.dev>
References: <67482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67482#issuecomment-524831993
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#57062 (comment)](https://github.com/NixOS/nixpkgs/issues/57062#issuecomment-472600820).

I'm not sure what you're hinting at. I can easily get this working myself, but it's still a bug in 19.03.

If it's fear of backporting a newer driver, it should be doable to only use the newer driver when also using `linuxPackages_latest` (at least in theory :P), especially since the old one doesn't work at all.
