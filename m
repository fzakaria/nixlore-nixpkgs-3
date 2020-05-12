From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Tue, 12 May 2020 18:45:02 +0000
Message-ID: <87689.rc423955084@nixpkgs.nixlore.dev>
In-Reply-To: <87689.rc423950291@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.rc423950291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r423955084
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [
> +    wlroots wayland wayland-protocols wlroots
> +    pixman libxkbcommon
> +    libX11
> +    libGL libglvnd
> +  ];
> +
> +  enableParallelBuilding = true;

Done.
