From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vis: 2016-10-09 -> 0.3
Date: Sun, 26 Mar 2017 22:12:43 +0000
Message-ID: <24356.c289320625@nixpkgs.nixlore.dev>
In-Reply-To: <24356@nixpkgs.nixlore.dev>
References: <24356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24356#issuecomment-289320625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use:

$ nix-shell --pure -p vis

it works.

Looks like awesome wm taints my environment with LUA_CPATH:

```
LUA_CPATH=/nix/store/1vx62526wx0a78339217jp07py7yq8vw-lgi-0.9.1/lib/lua/5.2/?.so;/nix/store/dmjcdfdyr5plkcn7w2hhpifr75drwn0z-lua5.2-socket-3.0-rc1/lib/lua/5.2/?.so;/nix/store/dmjcdfdyr5plkcn7
w2hhpifr75drwn0z-lua5.2-socket-3.0-rc1/share/lua/5.2/?.so
```
