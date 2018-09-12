From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Wed, 12 Sep 2018 08:28:34 +0000
Message-ID: <46162.c420559376@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-420559376
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages
https://nixos.org/nix-dev/2015-March/016489.html
basically you can set nix.nixPath in your configuration.nix to have nixpkgs point at your local repository.
Or you can manually specify it in most nix commands via `-I nixpkgs=/home/carlos/nixpkgs`
