From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sun, 19 Apr 2020 13:12:01 +0000
Message-ID: <82694.rc410902079@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc410703679@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc410703679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r410902079
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/bootstrap.nix b/pkgs/development/compilers/dmd/bootstrap.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "2.090.1";

It's not just the version specifier. Also the sha256 of the package vs git would have to be updated. I'm thinking it'll be easier if we just update the bootstrap once in a while.
