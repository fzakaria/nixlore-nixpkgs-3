From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [WIP] anbox: init at 2018-01-06
Date: Wed, 28 Feb 2018 14:24:12 +0000
Message-ID: <33970.rc171259619@nixpkgs.nixlore.dev>
In-Reply-To: <33970.patch.ee86aceb12e8@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev> <33970.patch.ee86aceb12e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970#discussion_r171259619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprocess-cpp/default.nix b/pkgs/development/libraries/libprocess-cpp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://dbus-cplusplus.sourceforge.net;
> +    description = "C++ API for D-BUS";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.goibhniu ];

same here.
