From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 1.3.2->1.3.4
Date: Sat, 20 Jun 2020 09:47:54 +0000
Message-ID: <82626.rc443117772@nixpkgs.nixlore.dev>
In-Reply-To: <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
References: <82626@nixpkgs.nixlore.dev> <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82626#discussion_r443117772
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchzip, jdk, makeWrapper, installShellFiles }:
> +{ stdenv, fetchzip, jdk, makeWrapper, installShellFiles, coreutils, gnused }:
>  
>  stdenv.mkDerivation rec {
>    pname = "micronaut";
> -  version = "1.3.2";
> +  version = "1.3.4";

```suggestion
  version = "1.3.6";
```
