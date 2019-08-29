From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add share path to XDG_DATA_DIRS for citrix-receiver
Date: Thu, 29 Aug 2019 22:23:29 +0000
Message-ID: <67689.c526384461@nixpkgs.nixlore.dev>
In-Reply-To: <67689@nixpkgs.nixlore.dev>
References: <67689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67689#issuecomment-526384461
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask, how you install `citrix-receiver`? I currently install it into `~/.nix-profile` and `~/.nix-profile/share` is part of `XDG_DATA_DIRS`. This is also the reason why I recommended to install it globally or via `nix-env -iA` (https://nixos.org/nixpkgs/manual/#sec-citrix-base)
