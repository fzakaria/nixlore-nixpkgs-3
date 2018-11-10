From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Sat, 10 Nov 2018 20:59:10 +0000
Message-ID: <49376.rc232465742@nixpkgs.nixlore.dev>
In-Reply-To: <49376.patch.fa623ad828ee@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.patch.fa623ad828ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232465742
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> +{ jre, stdenv, fetchurl, makeWrapper }:
> +

I don't think it's customary in nixpkgs to use two lines of whitespace like this.
