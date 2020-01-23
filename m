From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Thu, 23 Jan 2020 11:24:29 +0000
Message-ID: <78319.rc370063696@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#discussion_r370063696
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A platform game based on flipping gravity";
> +    longDescription = ''
> +      VVVVVV is a platform game all about exploring one simple mechanical
> +      idea - what if you reversed gravity instead of jumping? 
> +    '';
> +    homepage = https://thelettervsixtim.es;

Please quote the url
