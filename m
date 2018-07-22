From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Sun, 22 Jul 2018 18:43:42 +0000
Message-ID: <43972.rc204250574@nixpkgs.nixlore.dev>
In-Reply-To: <43972.patch.9acaa99425ae@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev> <43972.patch.9acaa99425ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#discussion_r204250574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonrpc-base/default.nix b/pkgs/development/python-modules/jsonrpc-base/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "jsonrpc-base";
> -  version = "1.0";
> +  version = "1.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1dl55n54ha5kf4x6hap2p1k3s4qa4w7g791wp2656rjg2zxfgywk";
> +    sha256 = "21f860c915617f6475aa1ac5a1ec11de03cce6b279741f25ad97d8a4c5b76c3c";

The update script gets the hashes from PyPI, where they are in a base16 format, see https://pypi.org/project/jsonrpc-base/#files.
