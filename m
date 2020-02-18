From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/aiohttp: disable test on 32bit platforms
Date: Tue, 18 Feb 2020 00:36:30 +0000
Message-ID: <80388.c587215255@nixpkgs.nixlore.dev>
In-Reply-To: <80388@nixpkgs.nixlore.dev>
References: <80388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80388#issuecomment-587215255
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you see if the NixOS test succeed? ofBorg apparently skipped i686-linux.

Yeah doing that now. It is pretty harmless though, but it's to make the nixosTests succeed on i686-linux. Will backport for https://github.com/NixOS/nixpkgs/issues/80379 once I've confirmed.
