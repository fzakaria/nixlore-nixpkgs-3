From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 08:17:01 +0000
Message-ID: <36108.rc171486798@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.33e16997b98d@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.33e16997b98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171486798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21394,6 +21393,8 @@ EOF
>    pysigset = callPackage ../development/python-modules/pysigset { };
>  
>    us = callPackage ../development/python-modules/us { };
> +
> +  websocket-client = callPackage ../development/python-modules/websocket-client { };

This is already packaged. It is called `websocket_client`.
