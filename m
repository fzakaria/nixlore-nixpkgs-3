From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: 0.10.0 -> 0.11.4
Date: Thu, 05 Jul 2018 17:02:28 +0000
Message-ID: <43050.rc200423648@nixpkgs.nixlore.dev>
In-Reply-To: <43050.patch.1e75b206a754@nixpkgs.nixlore.dev>
References: <43050@nixpkgs.nixlore.dev> <43050.patch.1e75b206a754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43050#discussion_r200423648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
> @@ -4,21 +4,21 @@ let
>    pythonPackages = python3.pkgs;
>  
>  in pythonPackages.buildPythonApplication rec {
> -  name = "coursera-dl-${version}";
> -  version = "0.10.0";
> +  pname = "coursera-dl-${version}";

Just `pname = "coursera-dl"`.
