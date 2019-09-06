From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong Nix expression URL for rxvt_unicode-with-plugins
Date: Fri, 06 Sep 2019 13:03:46 +0000
Message-ID: <68202.c528846125@nixpkgs.nixlore.dev>
In-Reply-To: <68202@nixpkgs.nixlore.dev>
References: <68202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68202#issuecomment-528846125
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it doesn't seem to have any meta data and `symlinkJoin` (which it uses) is in that directory.

Though I believe this is a bug in nixos-homepage.
