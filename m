From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vistafonts-cht: init
Date: Sun, 08 Aug 2021 03:23:33 +0000
Message-ID: <66437.rc684707571@nixpkgs.nixlore.dev>
In-Reply-To: <66437.patch.90fcd8e7a948@nixpkgs.nixlore.dev>
References: <66437@nixpkgs.nixlore.dev> <66437.patch.90fcd8e7a948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66437#discussion_r684707571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vista-fonts-cht/default.nix b/pkgs/data/fonts/vista-fonts-cht/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenvNoCC, fetchurl, cabextract }:
> +
> +
> +stdenvNoCC.mkDerivation {

```suggestion
{ lib, stdenvNoCC, fetchurl, cabextract }:

stdenvNoCC.mkDerivation {
```
