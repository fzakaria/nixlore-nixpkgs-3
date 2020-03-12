From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipbt: init at 20190601.d1519e0
Date: Thu, 12 Mar 2020 16:47:25 +0000
Message-ID: <82177.rc391753302@nixpkgs.nixlore.dev>
In-Reply-To: <82177.patch.db397cd2ffd8@nixpkgs.nixlore.dev>
References: <82177@nixpkgs.nixlore.dev> <82177.patch.db397cd2ffd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82177#discussion_r391753302
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipbt/default.nix b/pkgs/tools/misc/ipbt/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl, perl, ncurses }:
> +
> +let version = "20190601.d1519e0"; in stdenv.mkDerivation {
> +  inherit version;

```suggestion
  version = "20190601.d1519e0";
```
