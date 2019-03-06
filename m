From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Wed, 06 Mar 2019 06:08:33 +0000
Message-ID: <56328.rc262802253@nixpkgs.nixlore.dev>
In-Reply-To: <56328.rc259686034@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.rc259686034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r262802253
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ qtbase qtserialport ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GRBL controller application with G-Code visualizer written in Qt";
> +    homepage = https://github.com/Denvi/Candle;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.matti-kariluoma ];
> +    platforms = platforms.all;

Correct, ```platforms = platforms.all;``` can go.
