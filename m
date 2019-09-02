From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dqlite: 0.2.6 -> 1.0.0
Date: Mon, 02 Sep 2019 16:26:59 +0000
Message-ID: <67955.rc320014476@nixpkgs.nixlore.dev>
In-Reply-To: <67955.patch.2e8f06efce02@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev> <67955.patch.2e8f06efce02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955#discussion_r320014476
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

How do I generate these values?

cc @dtzWill @jokogr
