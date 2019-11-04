From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 04 Nov 2019 02:22:46 +0000
Message-ID: <67423.rc341890401@nixpkgs.nixlore.dev>
In-Reply-To: <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev> <67423.patch.8b0d8d650ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#discussion_r341890401
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3113,6 +3114,8 @@ in {
>  
>    jsonschema = callPackage ../development/python-modules/jsonschema { };
>  
> +  jsonschema3 = callPackage ../development/python-modules/jsonschema3 { };

no longer needed
