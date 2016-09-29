From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3netsrv: init at 1.1.0
Date: Thu, 29 Sep 2016 13:43:54 +0000
Message-ID: <19035.rc81139142@nixpkgs.nixlore.dev>
In-Reply-To: <19035.rc81137706@nixpkgs.nixlore.dev>
References: <19035@nixpkgs.nixlore.dev> <19035.rc81137706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19035#discussion_r81139142
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ps3netsrv/default.nix b/pkgs/servers/ps3netsrv/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchgit, gnugrep }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ps3netsrv-${version}";

@rasendubi what exactly does this mean? do you have an example?

EDIT: i think i know what you mean, you want `name = "ps3netsrv-1.1.0";` ?
However I do feel like how it is currently handle is more correct than hard-coding the version inside the string.
