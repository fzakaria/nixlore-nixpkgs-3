From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 20170613 -> 2017-09-29T19-16-56Z
Date: Sun, 08 Oct 2017 12:48:16 +0000
Message-ID: <29994.rc143353757@nixpkgs.nixlore.dev>
In-Reply-To: <29994.rc143351827@nixpkgs.nixlore.dev>
References: <29994@nixpkgs.nixlore.dev> <29994.rc143351827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29994#discussion_r143353757
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -1,14 +1,13 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "minio-${shortVersion}";
> +  name = "minio-${version}";
>  
> -  shortVersion = "20170613";
> -  longVersion = "2017-06-13T19-01-01Z";
> +  version = "2017-09-29T19-16-56Z";

I guess it allows for a pretty rapid release cycle 😉
