From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pb_cli: 1.0 -> 2019-03-10
Date: Sat, 09 Mar 2019 23:10:14 +0000
Message-ID: <57167.rc264017834@nixpkgs.nixlore.dev>
In-Reply-To: <57167.patch.57bfa0c39522@nixpkgs.nixlore.dev>
References: <57167@nixpkgs.nixlore.dev> <57167.patch.57bfa0c39522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57167#discussion_r264017834
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pb_cli/default.nix b/pkgs/tools/misc/pb_cli/default.nix
> @@ -7,17 +7,15 @@ assert clipboard -> xclip != null;
>  
>  stdenv.mkDerivation rec {
>    name = "pb_cli-${version}";
> -  version = "1.0";
> +  version = "2.0";

Thanks for the update! Please correct me if I'm wrong, but it looks like this version number 2.0 is something invented for Nixpkgs.

https://nixos.org/nixpkgs/manual/#sec-package-naming

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
