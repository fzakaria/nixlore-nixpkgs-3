From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texpretty: init at 0.02
Date: Mon, 19 Mar 2018 10:17:04 +0000
Message-ID: <35538.rc175383655@nixpkgs.nixlore.dev>
In-Reply-To: <35538.patch.00c7fac3300d@nixpkgs.nixlore.dev>
References: <35538@nixpkgs.nixlore.dev> <35538.patch.00c7fac3300d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35538#discussion_r175383655
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4947,6 +4947,8 @@ with pkgs;
>  
>    texmaker = callPackage ../applications/editors/texmaker { };
>  
> +  texpretty = callPackage ../tools/text/texpretty { };

Please put this line in the `### TOOLS` section in `all-packages.nix`.
