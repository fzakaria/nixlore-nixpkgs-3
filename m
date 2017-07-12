From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: init at 16.0.633
Date: Wed, 12 Jul 2017 12:38:44 +0000
Message-ID: <27326.rc126941759@nixpkgs.nixlore.dev>
In-Reply-To: <27326.patch.41802312fb90@nixpkgs.nixlore.dev>
References: <27326@nixpkgs.nixlore.dev> <27326.patch.41802312fb90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27326#discussion_r126941759
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -0,0 +1,75 @@
> [...]
> +      fi
> +    done
> +  '';
> +  meta = {
> +    description = "3D animation application software";
> +    homepage = "https://sidefx.com";
> +    license = stdenv.lib.licenses.unfree;
> +    platforms = stdenv.lib.platforms.linux;

Are you willing to put yourself as the maintainer of the package?
