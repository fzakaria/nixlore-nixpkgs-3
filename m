From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 15:20:35 +0000
Message-ID: <87689.rc426162873@nixpkgs.nixlore.dev>
In-Reply-To: <87689.rc426150434@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.rc426150434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r426162873
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    wlroots wayland wayland-protocols wlroots
> +    pixman libxkbcommon
> +    libX11
> +    libGL libglvnd
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GLPaper is a wallpaper program for wlroots based wayland compositors such as sway that allows you to render glsl shaders as your wallpaper";

That's better, thank you.
