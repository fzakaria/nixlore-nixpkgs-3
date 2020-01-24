From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gavrasm: init at 4.5
Date: Fri, 24 Jan 2020 17:39:19 +0000
Message-ID: <78217.rc370756670@nixpkgs.nixlore.dev>
In-Reply-To: <78217.rc370594293@nixpkgs.nixlore.dev>
References: <78217@nixpkgs.nixlore.dev> <78217.rc370594293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78217#discussion_r370756670
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gavrasm/default.nix b/pkgs/development/compilers/gavrasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  
> +  meta = with stdenv.lib; {
> +    homepage = http://www.avr-asm-tutorial.net/gavrasm;
> +    description = "AVR Assembler for ATMEL AVR-Processors";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ mafo ];
> +    platforms = platforms.linux;
> +    inherit version;

OK Thx, I changed it..  (meta.version was in the `default.nix` I used as template (but that maybe wrong))
