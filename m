From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Tue, 21 Apr 2020 19:03:27 +0000
Message-ID: <85707.c617354575@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617354575
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an issue with libinput, from looking at your config.
If you could somehow override the version of libinput used by the module, so that it is the version from 19.09, you'd know for sure. 

It's also bit strange, you have many root channels
> "nixos-20.03.1422.1e90c46c2d9, nixos-19.09-19.09.2426.9237a09d8ed, nixos-unstable-20.09pre222244.22a3bf9fb9e, nixos-unstable-small-20.09pre222254.77cb7ad618a"
