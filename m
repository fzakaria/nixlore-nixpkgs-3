From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Fri, 14 Apr 2017 11:04:45 +0000
Message-ID: <24829.rc111561275@nixpkgs.nixlore.dev>
In-Reply-To: <24829.rc111387962@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev> <24829.rc111387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#discussion_r111561275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "apitrace-${version}";
> -  version = "7.1";
> +  version = "7.1-git-20170411";

But, you would have to be sure about the release scheme. Otherwise there could be a 7.1.1.
