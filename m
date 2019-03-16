From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datovka, libisds: init at 4.12.0 and 0.10.8; added maintainer cptMikky
Date: Sat, 16 Mar 2019 02:49:01 +0000
Message-ID: <57031.rc266186476@nixpkgs.nixlore.dev>
In-Reply-To: <57031.patch.c4f703a75d77@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev> <57031.patch.c4f703a75d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031#discussion_r266186476
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, libxml2, libisds, qmake, qtbase, qtsvg }:
> +
> +stdenv.mkDerivation rec {
> +  name = "datovka-${version}";

```suggestion
  pname = "datovka";
```
