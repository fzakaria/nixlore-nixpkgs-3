From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Fri, 09 Feb 2018 15:36:46 +0000
Message-ID: <34681.rc167260603@nixpkgs.nixlore.dev>
In-Reply-To: <34681.rc166788335@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.rc166788335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r167260603
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    #substituteInPlace \
> +    #  $out/share/applications/masterpdfeditor4.desktop \
> +    #  --replace /opt/ $out/opt/
> +  '';
> +
> +  preFixup = let
> +    libPath = lib.makeLibraryPath [
> +      stdenv.cc.cc.lib

Done. Thanks for this one :-)
