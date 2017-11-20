From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-jdbc: init at 3.20.0
Date: Mon, 20 Nov 2017 03:41:50 +0000
Message-ID: <31816.rc151897449@nixpkgs.nixlore.dev>
In-Reply-To: <31816.rc151858388@nixpkgs.nixlore.dev>
References: <31816@nixpkgs.nixlore.dev> <31816.rc151858388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31816#discussion_r151897449
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqlite/jdbc/default.nix b/pkgs/servers/sql/sqlite/jdbc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  unpackPhase = "true";
> +
> +  buildInputs = [
> +  ];
> +
> +  buildPhase = "true";

Seems like good advice, will do.
