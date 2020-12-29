From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timg: init at 2020-04-09, tiv: init at 2020-04-09
Date: Tue, 29 Dec 2020 04:47:20 +0000
Message-ID: <85697.rc549566483@nixpkgs.nixlore.dev>
In-Reply-To: <85697.patch.06034e9109d0@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev> <85697.patch.06034e9109d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697#discussion_r549566483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tiv/default.nix b/pkgs/tools/misc/tiv/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, pkgs, fetchFromGitHub }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "tiv-${version}";

```suggestion
  pname = "tiv";
```
