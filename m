From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild pollutes current directory with "result" symlink
Date: Fri, 02 Nov 2018 21:49:55 +0000
Message-ID: <12665.c435519556@nixpkgs.nixlore.dev>
In-Reply-To: <12665@nixpkgs.nixlore.dev>
References: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-435519556
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's another place in general where the Nix tooling just feels inconsistent... It looks like boot/switch were special cased to not drop the out link, rather than making it a proper flag to `nixos-rebuild`...
