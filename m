From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 20:59:21 +0000
Message-ID: <67827.rc319736169@nixpkgs.nixlore.dev>
In-Reply-To: <67827.rc319735235@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.rc319735235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319736169
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -12,13 +12,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner  = "yosyshq";
>      repo   = "nextpnr";
> -    rev    = "c192ba261d77ad7f0a744fb90b01e4a5b63938c4";
> -    sha256 = "0g2ar1z89b31qw5vgqj2rrcv9rzncs94184dgcsrz19p866654mf";
> +    rev    = "cce5cb65c108140d997eb60ffd92a9fc7ad02a5c";
> +    sha256 = "16yb3i3igfzyvvsry643ys6c10pz7y6dx8885qrdya7xl7frr5fs";

thanks, added!
