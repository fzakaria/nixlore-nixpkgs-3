From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clerk: init at 875963b
Date: Thu, 13 Oct 2016 19:14:35 +0000
Message-ID: <19505.rc83290645@nixpkgs.nixlore.dev>
In-Reply-To: <19505.patch.d6d6456b8692@nixpkgs.nixlore.dev>
References: <19505@nixpkgs.nixlore.dev> <19505.patch.d6d6456b8692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19505#discussion_r83290645
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clerk/default.nix b/pkgs/applications/audio/clerk/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, rofi, mpc_cli, perl, utillinux, pythonPackages }:
> +
> +stdenv.mkDerivation {
> +  name = "clerk";

Is there a reason not to use a released version? https://github.com/carnager/clerk/
Please use also include the version number in the name or suffix with "-unstable-13-10-2016" for unstable versions.
