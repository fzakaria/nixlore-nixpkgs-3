From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sat, 18 Apr 2020 22:19:41 +0000
Message-ID: <82694.rc410759692@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc410703679@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc410703679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r410759692
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/bootstrap.nix b/pkgs/development/compilers/dmd/bootstrap.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "2.090.1";

No particular reason. I followed what `rust` did: https://github.com/NixOS/nixpkgs/blob/7f00b33261d65849027245115d19954ea3e67c5b/pkgs/development/compilers/rust/1_42.nix#L22
