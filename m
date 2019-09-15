From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sun, 15 Sep 2019 15:58:21 +0000
Message-ID: <65438.rc324469793@nixpkgs.nixlore.dev>
In-Reply-To: <65438.rc324464819@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.rc324464819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r324469793
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  pname = "tome2";
> +  description = "A dungeon crawler similar to Angband, based on the works of Tolkien";
> +
> +  desktopItem = makeDesktopItem {
> +    desktopName = pname;
> +    name = pname;
> +    exec = "@out@/bin/${pname}-x11";

Changed the @out@ thing to just name of the binary. Or was there something else you meant?
