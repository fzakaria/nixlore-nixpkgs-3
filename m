From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pps-tools: init at v1.0.2, enable for chrony, gpsd, ntp
Date: Mon, 02 Jul 2018 22:19:09 +0000
Message-ID: <42889.rc199637003@nixpkgs.nixlore.dev>
In-Reply-To: <42889.r133795617@nixpkgs.nixlore.dev>
References: <42889@nixpkgs.nixlore.dev> <42889.r133795617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42889#discussion_r199637003
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pps-tools/default.nix b/pkgs/development/libraries/pps-tools/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  baseName = "pps-tools";
> +  version = "v1.0.2";

`v` is a part of `rev`, it is not a part of `version`.
