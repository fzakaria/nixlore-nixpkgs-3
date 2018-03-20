From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: 0.6.1 -> 0.6.2
Date: Tue, 20 Mar 2018 18:25:02 +0000
Message-ID: <31944.rc175875861@nixpkgs.nixlore.dev>
In-Reply-To: <31944.patch.24b50323f752@nixpkgs.nixlore.dev>
References: <31944@nixpkgs.nixlore.dev> <31944.patch.24b50323f752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31944#discussion_r175875861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -2,12 +2,12 @@
>  
>  pythonPackages.buildPythonApplication rec {
>    pname = "simp_le-client";
> -  version = "0.6.1";
> +  version = "0.6.2";
>    name = "${pname}-${version}";

No need for a `name` here.
