From: "yawnt" <yawnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Fri, 02 Sep 2022 19:06:58 +0000
Message-ID: <30336.c1235819622@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1235819622
X-GitHub-Login: yawnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a bit of a different approach from @io12 (although big inspiration, thanks!!)

https://github.com/yawnt/declarative-nix-flatpak

seems to work and is quite fast. doesn't really much deal with dedup because if you update a runtime, all apps under that runtime are supposed to be compatible so you only ever need one copy of each "branch" (i think).

it's kinda a rough PoC but if there's some interest i'm happy to maybe clean it up?
