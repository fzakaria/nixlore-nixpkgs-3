From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [WIP] anbox: init at 2018-01-06
Date: Thu, 01 Mar 2018 23:16:26 +0000
Message-ID: <33970.rc171724632@nixpkgs.nixlore.dev>
In-Reply-To: <33970.rc171259556@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev> <33970.rc171259556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970#discussion_r171724632
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus-cpp/default.nix b/pkgs/development/libraries/dbus-cpp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://dbus-cplusplus.sourceforge.net;
> +    description = "C++ API for D-BUS";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.goibhniu ];

maintainer left in due to copy-pasting ;)
most of my commits will be replaced by those in Volth's branch when I get a chance to finish that
