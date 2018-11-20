From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgconf: init at 1.5.4
Date: Tue, 20 Nov 2018 09:46:06 +0000
Message-ID: <50771.rc234931376@nixpkgs.nixlore.dev>
In-Reply-To: <50771.rc234762013@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev> <50771.rc234762013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771#discussion_r234931376
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  autogenPhase = ''
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Package compiler and linker metadata toolkit";
> +    homepage = https://git.dereferenced.org/pkgconf/pkgconf;

Any more concerns on this? The rest should be fixed.
