From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/aiohttp: disable test on 32bit platforms
Date: Tue, 18 Feb 2020 00:20:49 +0000
Message-ID: <80388.c587212475@nixpkgs.nixlore.dev>
In-Reply-To: <80388@nixpkgs.nixlore.dev>
References: <80388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80388#issuecomment-587212475
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer This couldn't even been CI'd by ofborg because it's on i686-linux.
I'm currently building this with
```
nix-build -A python3Packages.aiohttp --option system i686-linux
```
