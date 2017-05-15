From: "m3tti" <m3tti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm-tools: init at github master
Date: Mon, 15 May 2017 20:31:52 +0000
Message-ID: <25768.rc116593239@nixpkgs.nixlore.dev>
In-Reply-To: <25768.rc116502147@nixpkgs.nixlore.dev>
References: <25768@nixpkgs.nixlore.dev> <25768.rc116502147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25768#discussion_r116593239
X-GitHub-Login: m3tti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ecm-tools/default.nix b/pkgs/applications/misc/ecm-tools/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit }:
> +stdenv.mkDerivation rec {
> +  name = "ecm-tools";
> +  version = "master";

hi the current maintainer doesn't have any version number. should i just go for 1.0?
the application was written back in 2002
