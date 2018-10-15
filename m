From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 21:26:27 +0000
Message-ID: <43133.c430019531@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-430019531
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, I can reproduce it every time with -j8 -l8. Here is the fix: https://gitlab.com/accounts-sso/libsignon-glib/merge_requests/20

Nice :+1: 

> Which ones? I do not see it used in nixpkgs.

[gsignond](https://github.com/worldofpeace/nixpkgs/blob/gsignond/pkgs/development/libraries/gsignond/default.nix) can be wrapped with these [plugins](https://github.com/worldofpeace/nixpkgs/tree/gsignond/pkgs/development/libraries/gsignond/plugins).

I'm using it like [this](https://github.com/worldofpeace/nixpkgs/blob/fe57930e849d3e3708e1e18f3022f85d6e01af6b/nixos/modules/services/x11/desktop-managers/elementary.nix#L194)
