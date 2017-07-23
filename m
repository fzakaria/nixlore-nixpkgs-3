From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setroot: 1.4.4 -> 2.0.1
Date: Sun, 23 Jul 2017 09:21:09 +0000
Message-ID: <27564.rc128914337@nixpkgs.nixlore.dev>
In-Reply-To: <27564.rc128914260@nixpkgs.nixlore.dev>
References: <27564@nixpkgs.nixlore.dev> <27564.rc128914260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27564#discussion_r128914337
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/setroot/default.nix b/pkgs/tools/X11/setroot/default.nix
> @@ -5,14 +5,14 @@
>  assert enableXinerama -> libXinerama != null;
>  
>  stdenv.mkDerivation rec {
> -  version = "1.4.4";
> +  version = "2017-01-24";

Yes sorry should have mentioned that, forgot. Because the [latest commit](https://github.com/ttzhou/setroot/commit/16b07b3604708fb3ad7951a5f3743145fb450310) contains a bug fix. And it was commited nearly a year after v2.0 so it's unlikely there's going to be another new release soon, otherwise I would have just gone with v2.0.
