From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtutilities: 6.0.2 -> 6.0.3
Date: Fri, 24 Jan 2020 01:54:19 +0000
Message-ID: <78338.c577959742@nixpkgs.nixlore.dev>
In-Reply-To: <78338@nixpkgs.nixlore.dev>
References: <78338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78338#issuecomment-577959742
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Martchus That's cool that you are checking up on your package in Nixpkgs, thanks! The r-ryantm bot is pretty dumb and is just updating stuff in some kind of alphabetical order.

Thankfully, as you suggest, our packaging system does detect dependency changes and rebuilds things.

It seems like in the case of this particular upgrade, CMake didn't fail because r-ryantm was able to build it syncthingtray.
