From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 20:27:48 +0000
Message-ID: <88950.rc431422006@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r431422006
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -153,11 +172,11 @@ in stdenv.mkDerivation rec {
> [...]
> +      https://community.ardour.org/donate
>      '';
> -    homepage = "http://ardour.org/";
> +    homepage = "https://ardour.org/";
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.goibhniu maintainers.fps ];
> +    maintainers = with maintainers; [ goibhniu fps ];

I suppose, @fps is not active anymore. https://github.com/NixOS/nixpkgs/commits?author=fps
