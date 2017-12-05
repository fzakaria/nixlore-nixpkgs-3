From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 0.6.2 -> 1.1.0
Date: Tue, 05 Dec 2017 10:19:57 +0000
Message-ID: <32251.rc154901073@nixpkgs.nixlore.dev>
In-Reply-To: <32251.patch.ead4eca0b638@nixpkgs.nixlore.dev>
References: <32251@nixpkgs.nixlore.dev> <32251.patch.ead4eca0b638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32251#discussion_r154901073
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,17 +1,18 @@
>  { fetchFromGitHub, makeWrapper, pythonPackages, stdenv }:
>  
>  pythonPackages.buildPythonApplication rec {
> -  name = "backblaze-b2-${version}";
> -  version = "0.6.2";
> +  pname = "b2";

I don't see the value of separating this out.
