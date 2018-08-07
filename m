From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: 1.9.2 -> 2.1
Date: Tue, 07 Aug 2018 08:45:35 +0000
Message-ID: <44596.rc208146237@nixpkgs.nixlore.dev>
In-Reply-To: <44596.patch.35320067e882@nixpkgs.nixlore.dev>
References: <44596@nixpkgs.nixlore.dev> <44596.patch.35320067e882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44596#discussion_r208146237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duply/default.nix b/pkgs/tools/backup/duply/default.nix
> @@ -2,12 +2,13 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "duply-${version}";
> +  version = "2.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/ftplicity/duply%20%28simple%20duplicity%29/1.9.x/duply_1.9.2.tgz";
> -    sha256 = "1ay50rsr90dcnjncjclzfckqmxxnizmi4jhb5rsybfn0xdj0kz1b";
> +  url = "mirror://sourceforge/project/ftplicity/duply%20%28simple%20duplicity%29/2.1.x/duply_${version}.tgz";

indentation
