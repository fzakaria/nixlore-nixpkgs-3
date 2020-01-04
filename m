From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Sat, 04 Jan 2020 23:41:07 +0000
Message-ID: <49366.rc363060760@nixpkgs.nixlore.dev>
In-Reply-To: <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev> <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#discussion_r363060760
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, libtool , pkgconfig, glib, libxml2, libxslt, getopt, nixUnstable, disnix }:
> +
> +stdenv.mkDerivation rec {
> +  version="unstable-2018-04-26";
> +  name = "dydisnix-${version}";

```suggestion
  pname = "dydisnix";
```
