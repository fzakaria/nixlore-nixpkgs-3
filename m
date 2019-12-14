From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Sat, 14 Dec 2019 18:28:51 +0000
Message-ID: <53843.c565740735@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-565740735
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a black background in xmonad on this branch and unstable, which seems to be the expected outcome:
https://github.com/NixOS/nixpkgs/blob/856d0a44ec2bb097bd9db6c9363880cf03e06b97/nixos/modules/services/x11/desktop-managers/default.nix#L80

Tested with `~/.background-image` and that worked too.
