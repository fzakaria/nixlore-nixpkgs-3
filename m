From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-session: init at 4.4.0
Date: Fri, 24 Jan 2020 22:41:33 +0000
Message-ID: <78445.rc370874064@nixpkgs.nixlore.dev>
In-Reply-To: <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
References: <78445@nixpkgs.nixlore.dev> <78445.patch.90931eaa398c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78445#discussion_r370874064
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0hplck17rksfgqm2z58ajvz4p2m4zg6ksdpbc27ki20iv4fv620s";
> +  };
> +
> +  /* Run-time dependency libelogind found: NO (tried pkgconfig and cmake)
> +  Run-time dependency libsystemd-login found: NO (tried pkgconfig and cmake)
> +  Run-time dependency libsystemd found: NO (tried pkgconfig and cmake) */

At least when I ran it, systemd was found. Can you update these comments to be accurate?
