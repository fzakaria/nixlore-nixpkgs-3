From: "boj" <boj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] habitat: 0.32.2 -> 0.82.0
Date: Sat, 15 Jun 2019 01:26:00 +0000
Message-ID: <63105.rc294029898@nixpkgs.nixlore.dev>
In-Reply-To: <63105.rc293629108@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev> <63105.rc293629108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105#discussion_r294029898
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,24 +1,22 @@
>  { lib, fetchFromGitHub, rustPlatform, pkgconfig
> -, libsodium, libarchive, openssl }:
> +, libsodium, libarchive, openssl, zeromq }:
>  
>  with rustPlatform;
>  
>  buildRustPackage rec {
>    name = "habitat-${version}";

I’ve seen it either way here, so leaving it as it was unless someone else feels strongly about it.
