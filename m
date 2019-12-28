From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sat, 28 Dec 2019 09:09:56 +0000
Message-ID: <76185.rc361785521@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361369771@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361369771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361785521
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/bin
> +    cp xow $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/medusalix/xow";
> +    description = "Linux driver for the Xbox One wireless dongle";
> +    license = licenses.gpl2;

Oh, thanks! Fixed.
