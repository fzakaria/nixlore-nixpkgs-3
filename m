From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Wed, 18 Apr 2018 17:50:28 +0000
Message-ID: <39117.rc182514265@nixpkgs.nixlore.dev>
In-Reply-To: <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r182514265
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -97,13 +93,17 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      homepage = http://handbrake.fr/;
> -    description = "A tool for ripping DVDs into video files";
> +    description = "A tool for converting video files and ripping DVDs";

It is really not only DVD ripping software. It is a way much more.
