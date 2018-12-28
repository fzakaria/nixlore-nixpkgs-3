From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 2017.08.12 -> 2018.12.15
Date: Fri, 28 Dec 2018 06:05:37 +0000
Message-ID: <52994.rc244267578@nixpkgs.nixlore.dev>
In-Reply-To: <52994.rc244262987@nixpkgs.nixlore.dev>
References: <52994@nixpkgs.nixlore.dev> <52994.rc244262987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52994#discussion_r244267578
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "iverilog-${version}";
> -  version = "2017.08.12";
> +  version = "2018.12.15";

Not that there appear to be any consistency within Nixpkgs but shouldn't `unstable` be part of (p)name to more closely reflect the manual guidelines?
