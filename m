From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 16:57:59 +0000
Message-ID: <29989.rc142034753@nixpkgs.nixlore.dev>
In-Reply-To: <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.patch.717e6ac0c55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142034753
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An easy to use web application framework for C";
> +    homepage = https://kore.io;
> +    license = licenses.isc;
> +    platforms = platforms.all;
> +    maintainers = [ "John M. Harris, Jr. <johnmh@openblox.org>" ];

Could you add yourself to `lib/maintainers.nix`?
