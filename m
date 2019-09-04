From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] michabo: init at 0.1
Date: Wed, 04 Sep 2019 09:33:20 +0000
Message-ID: <63330.rc320663922@nixpkgs.nixlore.dev>
In-Reply-To: <63330.rc319721072@nixpkgs.nixlore.dev>
References: <63330@nixpkgs.nixlore.dev> <63330.rc319721072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63330#discussion_r320663922
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> +  desktopFile = writeText "michabo.desktop" ''
> +    [Desktop Entry]
> +    Type=Application
> +    Name=Michabo
> +    Exec=Michabo
> +  '';
> +in stdenv.mkDerivation rec {

Thanks, fixed
