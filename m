From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 27 Dec 2019 13:37:39 +0000
Message-ID: <73885.rc361665008@nixpkgs.nixlore.dev>
In-Reply-To: <73885.rc361232845@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.rc361232845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r361665008
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mv src/tuxedo_keyboard.ko $out/lib/modules/${kernel.modDirVersion}
> +  '';
> +
> +  meta = {
> +    description = "Full color keyboard driver for tuxedo computers laptops";
> +    homepage = "https://github.com/tuxedocomputers/tuxedo-keyboard/";
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ stdenv.lib.maintainers.blanky0230 ];

38640353a67a89294ec3c6ffdaa639591d40bdd8
