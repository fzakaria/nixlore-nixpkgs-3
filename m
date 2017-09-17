From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich2: 1.4 -> 3.2
Date: Sun, 17 Sep 2017 19:19:11 +0000
Message-ID: <29196.rc139318852@nixpkgs.nixlore.dev>
In-Reply-To: <29196@nixpkgs.nixlore.dev>
References: <29196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29196#discussion_r139318852
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openpa/default.nix b/pkgs/development/libraries/openpa/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, file }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec{

This looks like an accidental ws change
