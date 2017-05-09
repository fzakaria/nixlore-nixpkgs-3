From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Tue, 09 May 2017 22:27:54 +0000
Message-ID: <25654.rc115617385@nixpkgs.nixlore.dev>
In-Reply-To: <25654.rc115581782@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.rc115581782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115617385
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Brother MFC-L2700DN CUPS wrapper driver";
> +    homepage = "http://www.brother.com/";
> +    license = stdenv.lib.licenses.gpl2Plus;
> +    maintainers = [ stdenv.lib.maintainers.tv ];
> +    platforms = stdenv.lib.platforms.linux;

Despite its source archive name, mfcl2700dncupswrapper contains just generic Perl scripts and a PPD file.
