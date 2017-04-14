From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Fri, 14 Apr 2017 08:53:27 +0000
Message-ID: <24829.rc111548924@nixpkgs.nixlore.dev>
In-Reply-To: <24829.rc111387962@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev> <24829.rc111387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#discussion_r111548924
X-GitHub-Login: binarin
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

I'm a bit confused about @Mic92 suggestion to use just the `unstable-20170411` version, without any reference to the current stable version. What are the reasoning behind this?

I think that `7.1-unstable-`... not upgrading to 7.1, but upgrading to 7.2 (whenever it'll be released) is the desired outcome. So the `7.1-unstable-20170411` should be OK, isn't it?
