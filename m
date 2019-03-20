From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Wed, 20 Mar 2019 19:11:46 +0000
Message-ID: <19663.c474988365@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-474988365
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Sway 1.0 explicitly will refuse to start with nvidia drivers, anyway. You'd need to use nouvaeu.
2. The NUR supposedly has examples of importing modules but I've never gotten it to work. I actually wanted to do this as part of [nixpkgs-wayland](https://github.com/colemickens/nixpkgs-wayland).
