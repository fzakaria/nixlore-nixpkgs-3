From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixedsys-excelsior: init at 3.00.
Date: Fri, 16 Feb 2018 19:15:51 +0000
Message-ID: <35001.rc168846348@nixpkgs.nixlore.dev>
In-Reply-To: <35001.patch.91744fc76f5f@nixpkgs.nixlore.dev>
References: <35001@nixpkgs.nixlore.dev> <35001.patch.91744fc76f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35001#discussion_r168846348
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fixedsys-excelsior/default.nix b/pkgs/data/fonts/fixedsys-excelsior/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype/
> +    cp $src $out/share/fonts/truetype/${name}.ttf
> +  '';
> +
> +  meta = {
> +    description = "Fixedsys Excelsior is a pan-unicode version of Fixedsys";

Please do not use the package name in the short description; "foo is a bar" is better as simply "A bar"
