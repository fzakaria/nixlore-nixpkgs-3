From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Fri, 11 Nov 2016 14:35:42 +0000
Message-ID: <20311.rc87596643@nixpkgs.nixlore.dev>
In-Reply-To: <20311.rc87487631@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.rc87487631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87596643
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  grantlee,
> +  qtwebkit,
> +  qttools,
> +  qtconnectivity,
> +  libgit2,
> +  libssh2,
> +  curl
> +}:

Done.
