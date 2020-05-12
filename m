From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Tue, 12 May 2020 18:36:51 +0000
Message-ID: <87689.rc423950349@nixpkgs.nixlore.dev>
In-Reply-To: <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r423950349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "GLPaper is a wallpaper program for wlroots based wayland compositors such as sway that allows you to render glsl shaders as your wallpaper";
> +    homepage    = "https://bitbucket.org/Scoopta/glpaper";
> +    platforms   = platforms.linux;
> +    maintainers = [ ];

License?
