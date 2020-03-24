From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.15.4 -> 2.16.1
Date: Tue, 24 Mar 2020 13:56:27 +0000
Message-ID: <82876.rc397171099@nixpkgs.nixlore.dev>
In-Reply-To: <82876.patch.fbc01ec1bb37@nixpkgs.nixlore.dev>
References: <82876@nixpkgs.nixlore.dev> <82876.patch.fbc01ec1bb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82876#discussion_r397171099
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "gede";
> -  version = "2.15.4";
> +  version = "2.16.1";
>  
>    src = fetchurl {
>      url = "http://gede.acidron.com/uploads/source/${pname}-${version}.tar.xz";
> -    sha256 = "0bg7vyvznn1gn6w5yn14j59xph9psf2fyxr434pk62wmbzdpmkfg";
> +    sha256 = "0r8vxsw6q93iip522ghy53wf45rdyzw6npm3ndcfvdg774fkgkln";

    sha256 = "18a8n9yvhgkbc97p2995j7b5ncfdzy1fy13ahdafqmcpkl4r1hrj";
