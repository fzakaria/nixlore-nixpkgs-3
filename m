From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 2.1.3 -> 2.1.4
Date: Mon, 13 Nov 2017 07:01:04 +0000
Message-ID: <31588.rc150458961@nixpkgs.nixlore.dev>
In-Reply-To: <31588.patch.4b632d807437@nixpkgs.nixlore.dev>
References: <31588@nixpkgs.nixlore.dev> <31588.patch.4b632d807437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31588#discussion_r150458961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "godot-${version}";
> -  version = "2.1.3-stable";
> +  version = "2.1.4-stable";

```
version = "2.1.4";
...
rev = "${version}-stable";
```
