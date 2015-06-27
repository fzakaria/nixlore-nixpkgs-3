From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hotfixes for nixos-unstable
Date: Sat, 27 Jun 2015 20:52:44 +0000
Message-ID: <8480.c116140569@nixpkgs.nixlore.dev>
In-Reply-To: <8480@nixpkgs.nixlore.dev>
References: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480#issuecomment-116140569
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just read [...]svn-revision

Lol? svn revision?

> one can then do stuff like `$ nix-env -iA firefox -f`

Yes, but you can't do a `nixos-rebuild switch` with this scheme, so you need a clone of the packages (to rebuild services, for example).
