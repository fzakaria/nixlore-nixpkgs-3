From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Mon, 30 Jan 2017 08:08:14 +0000
Message-ID: <22259.c276000679@nixpkgs.nixlore.dev>
In-Reply-To: <22259@nixpkgs.nixlore.dev>
References: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259#issuecomment-276000679
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But why even symlink or import? If it's used by `configuration.nix`, it's applied globally already.
