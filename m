From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkdeveloptool: 1.3 -> unstable-2019-07-01
Date: Thu, 02 Apr 2020 11:29:14 +0000
Message-ID: <84034.rc402242137@nixpkgs.nixlore.dev>
In-Reply-To: <84034.rc401917606@nixpkgs.nixlore.dev>
References: <84034@nixpkgs.nixlore.dev> <84034.rc401917606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84034#discussion_r402242137
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rkdeveloptool/default.nix b/pkgs/misc/rkdeveloptool/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "rkdeveloptool";
> -  version = "1.3";
> +  version = "1.3-62";

Hm yeah, wasn't sure how to proceed since the application apparently is "stuck" in version 1.3. Will update to the version you proposed.
