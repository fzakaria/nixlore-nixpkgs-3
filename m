From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 03 Oct 2017 22:58:03 +0000
Message-ID: <30068.rc142545632@nixpkgs.nixlore.dev>
In-Reply-To: <30068.patch.8b362957c768@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.patch.8b362957c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r142545632
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroxml/default.nix b/pkgs/development/libraries/libroxml/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    sha256  = "0y0vc9n4rfbimjp28nx4kdfzz08j5xymh5xjy84l9fhfac5z5a0x";
> +  };
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.libroxml.net/";
> +    description = "This library is minimum, easy-to-use, C implementation for xml file parsing.";
> +    license = licenses.lgpl3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ ];

Again, maintainers must be set.
