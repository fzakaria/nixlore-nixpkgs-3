From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itk: 5.0.0 -> 5.0.1
Date: Thu, 15 Aug 2019 10:59:25 +0000
Message-ID: <66567.rc314262270@nixpkgs.nixlore.dev>
In-Reply-To: <66567.rc314246406@nixpkgs.nixlore.dev>
References: <66567@nixpkgs.nixlore.dev> <66567.rc314246406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66567#discussion_r314262270
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
> @@ -1,11 +1,14 @@
> [...]
> -  name = "itk-5.0.0";
> +  pname = "itk";
> +  version = "5.0.1";
>  
> -  src = fetchurl {
> -    url = mirror://sourceforge/itk/InsightToolkit-5.0.0.tar.xz;
> -    sha256 = "0bs63mk4q8jmx38f031jy5w5n9yy5ng9x8ijwinvjyvas8cichqi";
> +  src = fetchFromGitHub {

Their github repository is listed at the bottom on this page https://itk.org/ITK/resources/software.html
