From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [r19.03] squid, squid4: add patches fixing CVE-2019-13345
Date: Sun, 14 Jul 2019 21:59:32 +0000
Message-ID: <64745.rc303263203@nixpkgs.nixlore.dev>
In-Reply-To: <64745.patch.c62d44b9e1f1@nixpkgs.nixlore.dev>
References: <64745@nixpkgs.nixlore.dev> <64745.patch.c62d44b9e1f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64745#discussion_r303263203
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/squid/4.nix b/pkgs/servers/squid/4.nix
> @@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
>      sha256 = "10pfx44mps5ng1806rqdwx8jv8b2n25kjvx37dcd4x2mgzdfc1a9";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Same note as on the other PR (https://github.com/NixOS/nixpkgs/pull/64744#discussion_r303263072)
