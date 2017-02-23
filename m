From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hiawatha: Init at 10.5
Date: Thu, 23 Feb 2017 20:43:01 +0000
Message-ID: <23060.rc102813053@nixpkgs.nixlore.dev>
In-Reply-To: <23060.rc102654581@nixpkgs.nixlore.dev>
References: <23060@nixpkgs.nixlore.dev> <23060.rc102654581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23060#discussion_r102813053
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchurl, cmake,
> +pkgs, libxslt, zlib, libxml2,

Done @LnL7
