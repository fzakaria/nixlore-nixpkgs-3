From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosinfo: CVE-2019-13313
Date: Tue, 16 Jul 2019 20:16:22 +0000
Message-ID: <64911.rc304099309@nixpkgs.nixlore.dev>
In-Reply-To: <64911.rc304091918@nixpkgs.nixlore.dev>
References: <64911@nixpkgs.nixlore.dev> <64911.rc304091918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64911#discussion_r304099309
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -21,6 +21,16 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./osinfo-db-data-dir.patch
> +    (fetchpatch {

I think all that information is hold by NIST which is publishing the CVEs. Each CVE contains all related links, so in this case https://nvd.nist.gov/vuln/detail/CVE-2019-13313
