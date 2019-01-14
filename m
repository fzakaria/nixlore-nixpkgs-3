From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvcd: init at 0.1.4
Date: Mon, 14 Jan 2019 17:48:18 +0000
Message-ID: <53947.c454096751@nixpkgs.nixlore.dev>
In-Reply-To: <53947@nixpkgs.nixlore.dev>
References: <53947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53947#issuecomment-454096751
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Tested using sandboxing (nix.useSandbox on NixOS, or option sandbox in nix.conf on non-NixOS) - 
> Can't figure it out. Works fine with nix-shell --pure.

By this we mean https://nixos.wiki/wiki/Nix_Package_Manager#Sandbox_builds.
And it's default enabled for NixOS since 18.09 I think.
