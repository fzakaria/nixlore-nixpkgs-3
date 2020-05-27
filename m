From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv crashes with scripts using luasocket
Date: Wed, 27 May 2020 05:13:06 +0000
Message-ID: <88584.c634432909@nixpkgs.nixlore.dev>
In-Reply-To: <88584@nixpkgs.nixlore.dev>
References: <88584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88584#issuecomment-634432909
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this in Debian Buster, Xubuntu 20.04 and Arch Linux.

Can you try and test this when the luasocket rock is installed in a non default location and you use `LUA_PATH` and `LUA_CPATH` pointing to that location?
