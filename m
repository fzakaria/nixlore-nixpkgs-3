From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twilight: init at 2018-04-19
Date: Sun, 22 Apr 2018 17:48:39 +0000
Message-ID: <39168.rc183245089@nixpkgs.nixlore.dev>
In-Reply-To: <39168.rc183215420@nixpkgs.nixlore.dev>
References: <39168@nixpkgs.nixlore.dev> <39168.rc183215420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39168#discussion_r183245089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/twilight/default.nix b/pkgs/tools/graphics/twilight/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -Dm755 twilight $out/bin/twilight
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Redo of IRIX twilight backdrop in old school OpenGL";
> +    homepage = src.meta.homepage;
> +    license = licenses.mit;
> +    platforms = platforms.linux;

@Mic92 No, sorry
