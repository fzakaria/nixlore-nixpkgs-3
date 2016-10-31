From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faust 1 and 2 update, plus adapt affected pkgs
Date: Mon, 31 Oct 2016 11:44:12 +0000
Message-ID: <19992.rc85723425@nixpkgs.nixlore.dev>
In-Reply-To: <19992.patch.f63c179b0b0e@nixpkgs.nixlore.dev>
References: <19992@nixpkgs.nixlore.dev> <19992.patch.f63c179b0b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19992#discussion_r85723425
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix b/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
> @@ -1,22 +1,28 @@
> -{ stdenv, fetchFromGitHub, faust2jaqt, faust2lv2gui }:
> +{ stdenv, fetchFromGitHub, faust2jaqt, faust2lv2 }:
>  stdenv.mkDerivation rec {
>    name = "faustCompressors-${version}";
> -  version = "0.1.1";
> +  version = "v1.1.1";

this v should not be here
