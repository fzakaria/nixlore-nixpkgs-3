From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:40:24 +0000
Message-ID: <75866.rc359347424@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.ea15465201a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359347424
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacenav-cube-example/default.nix b/pkgs/applications/misc/spacenav-cube-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    homepage = "http://spacenav.sourceforge.net/";
> +    description = "An example application to test the spacenavd driver";
> +    license = stdenv.lib.licenses.bsd3;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = [ stdenv.lib.maintainers.sohalt ];
> +  }

Missing `;`
