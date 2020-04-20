From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Mon, 20 Apr 2020 07:51:42 +0000
Message-ID: <82694.rc411167687@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc410703679@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc410703679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r411167687
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/bootstrap.nix b/pkgs/development/compilers/dmd/bootstrap.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "2.090.1";

Ok
