From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Mon, 01 May 2017 16:24:52 +0000
Message-ID: <25249.rc114149464@nixpkgs.nixlore.dev>
In-Reply-To: <25249.patch.5aeab6cce8a7@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev> <25249.patch.5aeab6cce8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#discussion_r114149464
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    longDescription = ''
> +      ImageJ is a public domain Java image processing program
> +      inspired by NIH Image for the Macintosh.
> +      It runs on any computer with a Java 1.4 or later virtual machine.
> +    '';
> +    license = lib.licenses.publicDomain;
> +    platforms = with stdenv.lib.platforms; linux;
> +    maintainers = [ "Yuri Aisaka <yuri.aisaka+nix@gmail.com>" ];

Please add an entry to `lib/maintainers.nix`
