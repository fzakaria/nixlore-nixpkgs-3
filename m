From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Yade: init at 2017.01a
Date: Tue, 27 Jun 2017 16:51:21 +0000
Message-ID: <26873.rc124332428@nixpkgs.nixlore.dev>
In-Reply-To: <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev> <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873#discussion_r124332428
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      python2Packages.wrapPython
> +      gmp.dev
> +      mpfr.dev
> +      bzip2.dev
> +      zlib.dev 
> +      glib.dev
> +      pcre.dev
> +      boost.dev

Did try to cross compile this package?
