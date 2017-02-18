From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build xmonad
Date: Sat, 18 Feb 2017 01:46:40 +0000
Message-ID: <22919.c280811624@nixpkgs.nixlore.dev>
In-Reply-To: <22919@nixpkgs.nixlore.dev>
References: <22919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22919#issuecomment-280811624
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `xmonad-extras = doJailbreak super.xmonad-extras;` to `pkgs/development/haskell-modules/configuration-common.nix` does work, but this is a rather scary breaking change to what I imagine is a lot of users' xmonad configurations. Should this jailbreak be incorporated into nixpkgs proper?
