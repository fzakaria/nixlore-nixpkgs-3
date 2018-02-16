From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpc: init at version 20070122
Date: Fri, 16 Feb 2018 19:20:58 +0000
Message-ID: <34965.rc168847542@nixpkgs.nixlore.dev>
In-Reply-To: <34965.patch.2b7e912c5789@nixpkgs.nixlore.dev>
References: <34965@nixpkgs.nixlore.dev> <34965.patch.2b7e912c5789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34965#discussion_r168847542
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/libdsk/default.nix b/pkgs/misc/emulators/libdsk/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1fdypk6gjkb4i2ghnbn3va50y69pdym51jx3iz9jns4636z4sfqd";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "a library for accessing discs and disc image files";
> +    homepage = http://www.seasip.info/Unix/LibDsk/ ;
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.genesis ];

It's generally preferred to use a maintainer handle that matches the github handle.
