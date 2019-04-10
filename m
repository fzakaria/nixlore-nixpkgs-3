From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmfd: init at 1.1.3
Date: Wed, 10 Apr 2019 02:39:54 +0000
Message-ID: <52948.rc273771517@nixpkgs.nixlore.dev>
In-Reply-To: <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev> <52948.patch.c0217d79fbac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948#discussion_r273771517
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nmfd";
> +  version = "1.1.3";

```suggestion
  version = "1.1.3";
  
```
