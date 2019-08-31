From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 16:14:56 +0000
Message-ID: <67827.rc319729032@nixpkgs.nixlore.dev>
In-Reply-To: <67827.patch.8558c992b7ed@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.patch.8558c992b7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319729032
X-GitHub-Login: q3k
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

Nit: Yosys 0.9 was [released](https://github.com/YosysHQ/yosys/releases/tag/yosys-0.9) 5 days ago. Shouldn't we use that instead?
