From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Sat, 03 Jul 2021 18:40:44 +0000
Message-ID: <85698.rc663395839@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r663395839
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/grfcodec.nix b/pkgs/games/openttd/grfcodec.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, boost, cmake, git }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "openttd-grfcodec";
> +  version = "6.0.6+git20210310";

```suggestion
  version = "unstable-2021-03-10";
```
