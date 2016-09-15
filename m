From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteltorito: init at 0.6
Date: Thu, 15 Sep 2016 09:46:11 +0000
Message-ID: <18614.rc78925740@nixpkgs.nixlore.dev>
In-Reply-To: <18614.rc78880887@nixpkgs.nixlore.dev>
References: <18614@nixpkgs.nixlore.dev> <18614.rc78880887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18614#discussion_r78925740
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/geteltorito/default.nix b/pkgs/tools/misc/geteltorito/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, perl, ronn, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "geteltorito-${version}";
> +  version = "0.5";

Wow, the readme still said 0.5. Very inconsistent.
