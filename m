From: "matti-kariluoma" <matti-kariluoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Sat, 02 Mar 2019 16:27:55 +0000
Message-ID: <56328.rc261832608@nixpkgs.nixlore.dev>
In-Reply-To: <56328.rc259686034@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.rc259686034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r261832608
X-GitHub-Login: matti-kariluoma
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

I don't understand, which line should I delete? I infer platforms =
