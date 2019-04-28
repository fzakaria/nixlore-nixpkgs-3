From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Generate python3 docs
Date: Sun, 28 Apr 2019 07:23:20 +0000
Message-ID: <57009.rc279181191@nixpkgs.nixlore.dev>
In-Reply-To: <57009.patch.760df4b15323@nixpkgs.nixlore.dev>
References: <57009@nixpkgs.nixlore.dev> <57009.patch.760df4b15323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57009#discussion_r279181191
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix b/pkgs/development/interpreters/python/cpython/docs/2.7-html.nix
> @@ -3,10 +3,10 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  name = "python27-docs-html-2.7.3";
> +  name = "python27-docs-html-2.7.16";
>    src = fetchurl {
> -    url = http://docs.python.org/ftp/python/doc/2.7.3/python-2.7.3-docs-html.tar.bz2;
> -    sha256 = "1hg92n0mzl9w6j33b2h0bf2vy6fsxnpxfdc3qw760vcm0y00155j";
> +    url = http://docs.python.org/ftp/python/doc/2.7.16/python-2.7.16-docs-html.tar.bz2;

and then use it here
