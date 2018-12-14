From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown: 2.6.10 -> 3.0.1
Date: Fri, 14 Dec 2018 17:24:57 +0000
Message-ID: <52058.rc241830350@nixpkgs.nixlore.dev>
In-Reply-To: <52058.patch.c79bb2456174@nixpkgs.nixlore.dev>
References: <52058@nixpkgs.nixlore.dev> <52058.patch.c79bb2456174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52058#discussion_r241830350
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
> @@ -7,17 +7,14 @@
> [...]
>  buildPythonPackage rec {
>    pname = "Markdown";
> -  version = "2.6.10";
> +  version = "3.0.1";
>  
>    src = fetchPypi {
> -    extension = "zip";
> +    extension = "tar.gz";

This is the default, so the line can be removed.
