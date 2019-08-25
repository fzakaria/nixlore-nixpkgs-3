From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.moderngl_window: init at 1.2.0
Date: Sun, 25 Aug 2019 12:35:31 +0000
Message-ID: <67399.rc317396260@nixpkgs.nixlore.dev>
In-Reply-To: <67399.rc317396212@nixpkgs.nixlore.dev>
References: <67399@nixpkgs.nixlore.dev> <67399.rc317396212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67399#discussion_r317396260
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3674,6 +3674,8 @@ in {
>  
>    moderngl = callPackage ../development/python-modules/moderngl { };
>  
> +  moderngl_window = callPackage ../development/python-modules/moderngl_window { };

Ok, good to know! Does this also mean that I should update the directory name?
