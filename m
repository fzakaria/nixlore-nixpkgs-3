From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dqlite: 0.2.6 -> 1.0.0
Date: Sun, 08 Sep 2019 17:28:03 +0000
Message-ID: <67955.rc322020321@nixpkgs.nixlore.dev>
In-Reply-To: <67955.rc320014476@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev> <67955.rc320014476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955#discussion_r322020321
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite-replication/default.nix b/pkgs/development/libraries/sqlite-replication/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configureFlags = oldAttrs.configureFlags ++ [
> +      "--enable-replication"
> +      "--disable-amalgamation"
> +      "--disable-tcl"
> +  ];
> +
> +  # TODO: Document how to get these values

These are now in the sqlite-replication upstream repo so we don't need to track them in nixpkgs.
