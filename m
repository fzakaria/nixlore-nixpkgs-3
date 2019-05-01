From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.25 -> 4.29
Date: Wed, 01 May 2019 18:55:27 +0000
Message-ID: <60186.rc280175799@nixpkgs.nixlore.dev>
In-Reply-To: <60186.patch.b43d65288088@nixpkgs.nixlore.dev>
References: <60186@nixpkgs.nixlore.dev> <60186.patch.b43d65288088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60186#discussion_r280175799
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.29.nix b/pkgs/servers/softether/4.29.nix
> @@ -0,0 +1,228 @@
> +{ stdenv, fetchurl
> +, openssl, readline, ncurses, zlib
> +, dataDir ? "/var/lib/softether" }:
> +
> +stdenv.mkDerivation rec {
> +  name = "softether-${version}";
> +  version = "4.29";
> +  build = "9678";

```suggestion
  build = "9680";
```
now published upstream
