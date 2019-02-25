From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: 2.19.2 -> 2.20.1
Date: Mon, 25 Feb 2019 22:16:57 +0000
Message-ID: <52575.rc260043212@nixpkgs.nixlore.dev>
In-Reply-To: <52575.patch.e940aa700201@nixpkgs.nixlore.dev>
References: <52575@nixpkgs.nixlore.dev> <52575.patch.e940aa700201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52575#discussion_r260043212
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation {
>  
>    patches = [
>      ./docbook2texi.patch
> -    ./git-sh-i18n.patch
> +    #./git-sh-i18n.patch

Should this line (and the patch) be removed instead?
