From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-dock: init at 4.9.8
Date: Wed, 24 Apr 2019 13:37:21 +0000
Message-ID: <59244.c486232706@nixpkgs.nixlore.dev>
In-Reply-To: <59244@nixpkgs.nixlore.dev>
References: <59244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59244#issuecomment-486232706
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was originally thinking in defining the following in the deepin desktop manager module:
> instead of wrapping. It is a simpler technique already in use in nixos.

I think, in general, relying on the global environment like that is best to be avoided.
