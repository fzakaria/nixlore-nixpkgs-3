From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Fri, 19 Feb 2016 20:15:09 +0000
Message-ID: <1750.c186385710@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-186385710
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declarative user enviroment was the biggest benefit of using NixOS that I thought I would get after moving to NixOS.
Because of that this was my first target as NixOS user.
I found **package collections** on https://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once and started to do it that way, ended with https://github.com/kamilchm/.nixpkgs where I declare all packages and configs I need.
So if I'll need to move to different machine everything I need is just `git clone ...` and `nix-env -i all`.

Maybe I don't understand this PR correctly, but I can _port all of my config to another machine_ now without this PR.
But it would be great if we get standard solution with separate command design exactly for this :+1:
