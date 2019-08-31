From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 17:15:56 +0000
Message-ID: <67827.rc319730872@nixpkgs.nixlore.dev>
In-Reply-To: <67827.rc319729032@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.rc319729032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319730872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -8,14 +8,14 @@ with builtins;
>  
>  stdenv.mkDerivation rec {
>    pname = "yosys";
> -  version = "2019.08.21";
> +  version = "2019.08.31";

Yeah, I considered pinning to 0.9 but the nixpkgs Yosys package has always been on a git revision and there's already/still a bunch of stuff not in 0.9.
