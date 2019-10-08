From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: init at 20191008
Date: Tue, 08 Oct 2019 16:59:41 +0000
Message-ID: <70750.rc332625516@nixpkgs.nixlore.dev>
In-Reply-To: <70750.rc332596043@nixpkgs.nixlore.dev>
References: <70750@nixpkgs.nixlore.dev> <70750.rc332596043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70750#discussion_r332625516
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "1d2mlybkwyr0jw6paamazla2a1cyj60bs10i0lk9jclxnp780fy6";
> +  };
> +
> +  buildInputs = [ wayland obs-studio ];
> +
> +  preBuild = ''
> +    cd Release
> +  '';

I changed it during the review, and it was able to build. But I don't feel super strong about this. :)
