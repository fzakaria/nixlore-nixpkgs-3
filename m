From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Sat, 21 Oct 2017 03:58:39 +0000
Message-ID: <30629.rc146095955@nixpkgs.nixlore.dev>
In-Reply-To: <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev> <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#discussion_r146095955
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    meta = {
> +        description = "";
> +        homepage = "http://xosview.sourceforge.net/index.html";
> +        license = stdenv.lib.licenses.gpl1;
> +        maintainers = [ stdenv.lib.maintainers.seanz ];
> +        platforms = stdenv.lib.platforms.all;
> +    };
> +}

Use 2 space indentation for the file to be consistent with other nix expressions in nixpkgs.
