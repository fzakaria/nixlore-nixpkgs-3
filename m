From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Fri, 05 Apr 2019 09:09:10 +0000
Message-ID: <58960.rc272503505@nixpkgs.nixlore.dev>
In-Reply-To: <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r272503505
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      rev = version;
> +      sha256 = "1m7fwjw74fy8pgsvjda1c7awl2y5jr0r3fb5a6v5rddym5w52s0b";
> +    };
> +
> +  nativeBuildInputs =
> +    [ autoreconfHook
> +      gzip
> +      ruby

`ruby` seems unneeded by reading the homepage.
