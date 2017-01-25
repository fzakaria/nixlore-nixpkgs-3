From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gbsplay: init at version 2016-12-17
Date: Wed, 25 Jan 2017 23:02:52 +0000
Message-ID: <22146.rc97900474@nixpkgs.nixlore.dev>
In-Reply-To: <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
References: <22146@nixpkgs.nixlore.dev> <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22146#discussion_r97900474
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gbsplay/default.nix b/pkgs/applications/audio/gbsplay/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  #CFLAGS = "-I${libpulseaudio}/include";
> +  #LDFLAGS = "-L${libpulseaudio}/lib";
> +
> +#  preConfigure = ''
> +#    sed -i "s:check_include pulse/simple.h:check_include pulse/simple.h ${libpulseaudio}/include:" ./configure;
> +#  '';
> +  
> +  configureFlagsArray = [

Indentation is off for the rest of the file starting here.
