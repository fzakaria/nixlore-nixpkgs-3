From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] undaemonize: init at 2017-07-11
Date: Wed, 12 Jul 2017 11:10:17 +0000
Message-ID: <27325.rc126926252@nixpkgs.nixlore.dev>
In-Reply-To: <27325.patch.4a86fdd8a6ab@nixpkgs.nixlore.dev>
References: <27325@nixpkgs.nixlore.dev> <27325.patch.4a86fdd8a6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27325#discussion_r126926252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  name = "undaemonize";

add the date `<year>-<month>-<day>` of the commit you referring to here as version.
