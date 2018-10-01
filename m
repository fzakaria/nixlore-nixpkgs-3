From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 00:02:12 +0000
Message-ID: <43562.rc221478484@nixpkgs.nixlore.dev>
In-Reply-To: <43562.rc216162587@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev> <43562.rc216162587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#discussion_r221478484
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19527,6 +19527,8 @@ with pkgs;
>  
>    xpra = callPackage ../tools/X11/xpra { };
>    libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
> +  xpraVideoDummy = callPackage ../tools/X11/xpra/xf86-video-dummy { };

I don't think it needs to be top-level; you're right.
