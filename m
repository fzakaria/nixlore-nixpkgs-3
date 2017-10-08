From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 20170613 -> 2017-09-29T19-16-56Z
Date: Sun, 08 Oct 2017 10:26:10 +0000
Message-ID: <29994.rc143351086@nixpkgs.nixlore.dev>
In-Reply-To: <29994.rc142042455@nixpkgs.nixlore.dev>
References: <29994@nixpkgs.nixlore.dev> <29994.rc142042455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29994#discussion_r143351086
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -3,12 +3,12 @@
>  stdenv.mkDerivation rec {
>    name = "minio-${shortVersion}";
>  
> -  shortVersion = "20170613";
> -  longVersion = "2017-06-13T19-01-01Z";
> +  shortVersion = "20170805";
> +  longVersion = "2017-08-05T00-00-53Z";

The new version now only uses the long version which is now called `version`
