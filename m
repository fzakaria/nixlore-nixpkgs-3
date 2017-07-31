From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 19:36:08 +0000
Message-ID: <27796.rc130440750@nixpkgs.nixlore.dev>
In-Reply-To: <27796.rc130430522@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev> <27796.rc130430522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#discussion_r130440750
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postage/default.nix b/pkgs/applications/misc/postage/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, runCommand, postgresql, openssl } :
> +
> +stdenv.mkDerivation rec {
> +  name = "postage-${version}";
> +  version = "HEAD";

Good point. I went with a date for now until we get a new release.
