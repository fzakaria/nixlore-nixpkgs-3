From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quakespasm: init at 0.92.1
Date: Thu, 27 Apr 2017 17:16:06 +0000
Message-ID: <25160.rc113753189@nixpkgs.nixlore.dev>
In-Reply-To: <25160.rc112920492@nixpkgs.nixlore.dev>
References: <25160@nixpkgs.nixlore.dev> <25160.rc112920492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25160#discussion_r113753189
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDescription = ''
> +      QuakeSpasm is a modern, cross-platform Quake 1 engine based on FitzQuake.
> +      It includes support for 64 bit CPUs and custom music playback, a new sound driver, 
> +      some graphical niceities, and numerous bug-fixes and other improvements.
> +      Quakespasm utilizes either the SDL or SDL2 frameworks, so choose which one 
> +      works best for you. SDL is probably less buggy, but SDL2 has nicer features 
> +      and smoother mouse input - though no CD support.
> +    '';

Then include yourself as maintainer in the meta section and add yourself to `lib/maintainers.nix`. :)
