From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: 2019.03.27 -> 2019.08.1
Date: Thu, 01 Aug 2019 17:09:34 +0000
Message-ID: <65730.rc309804604@nixpkgs.nixlore.dev>
In-Reply-To: <65730.patch.9c50ec61895e@nixpkgs.nixlore.dev>
References: <65730@nixpkgs.nixlore.dev> <65730.patch.9c50ec61895e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65730#discussion_r309804604
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, autoconf, gperf, flex, bison }:
>  
>  stdenv.mkDerivation rec {
> -  name = "iverilog-${version}";
> -  version = "2019.03.27";
> +  pname = "iverilog";
> +  version = "2019.08.01";

Can you please rename this to ``unstable-2019-08-01`` as per https://nixos.org/nixpkgs/manual/#sec-package-naming please?
