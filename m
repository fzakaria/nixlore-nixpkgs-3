From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 21:33:37 +0000
Message-ID: <43133.c430021644@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-430021644
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [gsignond](https://github.com/worldofpeace/nixpkgs/blob/gsignond/pkgs/development/libraries/gsignond/default.nix) can be wrapped with these [plugins](https://github.com/worldofpeace/nixpkgs/tree/gsignond/pkgs/development/libraries/gsignond/plugins).
> 
> I'm using it like [this](https://github.com/worldofpeace/nixpkgs/blob/fe57930e849d3e3708e1e18f3022f85d6e01af6b/nixos/modules/services/x11/desktop-managers/elementary.nix#L194)

I am talking about `libgsignon-glib`, that one seems to be abandoned in favour of `libsingon-glib`, see the pull requests linked in the [elementary issue](https://github.com/elementary/os/issues/120).
