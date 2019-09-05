From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] michabo: init at 0.1
Date: Thu, 05 Sep 2019 13:03:40 +0000
Message-ID: <63330.rc321245045@nixpkgs.nixlore.dev>
In-Reply-To: <63330.rc320674897@nixpkgs.nixlore.dev>
References: <63330@nixpkgs.nixlore.dev> <63330.rc320674897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63330#discussion_r321245045
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, qmake
> +# qt
> +, qtbase
> +, qtwebsockets
> +}:
> +
> +let
> +  desktopFile = writeText "michabo.desktop" ''

None other than me not knowing about it :)
Updated
