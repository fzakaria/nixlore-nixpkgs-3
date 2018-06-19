From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Tue, 19 Jun 2018 11:44:29 +0000
Message-ID: <42122.rc196390578@nixpkgs.nixlore.dev>
In-Reply-To: <42122.rc195938362@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.rc195938362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r196390578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff b/pkgs/development/guile-modules/guile-reader/0001-fix-prototypes.diff
> @@ -0,0 +1,26 @@
> +diff --git a/src/reader.c b/src/reader.c

No, double quotes like regular string.

Edit: Actually, it should not be needed:

https://github.com/NixOS/nixpkgs/blob/9424664a91c42719ac62539fefe0cf5c2f843806/pkgs/desktops/deepin/deepin-terminal/default.nix#L15-L20
