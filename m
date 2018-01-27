From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: 2.3.3 -> 2.3.4
Date: Sat, 27 Jan 2018 08:59:12 +0000
Message-ID: <34321.rc164267636@nixpkgs.nixlore.dev>
In-Reply-To: <34321.patch.cda71dc907af@nixpkgs.nixlore.dev>
References: <34321@nixpkgs.nixlore.dev> <34321.patch.cda71dc907af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34321#discussion_r164267636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yq/default.nix b/pkgs/development/tools/yq/default.nix
> @@ -4,7 +4,7 @@ buildPythonApplication rec {
>  
>    name = "${pname}-${version}";

Please get rid of the `name`
