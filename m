From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosinfo: CVE-2019-13313
Date: Tue, 16 Jul 2019 19:56:31 +0000
Message-ID: <64911.rc304091918@nixpkgs.nixlore.dev>
In-Reply-To: <64911.patch.38ec5055494e@nixpkgs.nixlore.dev>
References: <64911@nixpkgs.nixlore.dev> <64911.patch.38ec5055494e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64911#discussion_r304091918
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -21,6 +21,16 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./osinfo-db-data-dir.patch
> +    (fetchpatch {

Can you link to something external for details on the cve's

Maybe
* https://www.redhat.com/archives/libosinfo/2019-July/msg00026.html
* https://www.openwall.com/lists/oss-security/2019/07/08/3
