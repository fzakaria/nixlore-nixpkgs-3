From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.jsbeautifier: init at 1.6.4.0
Date: Sun, 25 Sep 2016 20:48:55 +0000
Message-ID: <18958.rc80391693@nixpkgs.nixlore.dev>
In-Reply-To: <18958.patch.6aff7362c97d@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev> <18958.patch.6aff7362c97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958#discussion_r80391693
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6182,7 +6182,22 @@ in modules // {
> [...]
> +    src = pkgs.fetchgit {
> +      url = "https://github.com/editorconfig/editorconfig-core-py.git";
> +      rev = "582fbd04f9b31eb518afda56e2fc5378d24a07d6";
> +      sha256 = "0gapdrnw6wc75vq867ki2vhsynqn82jb80knf1d704db99cgbnjb";
> +    };
>  
> +    meta = {
> +      homepage = "http://editorconfig.org";

urls are special and do not need quotations
