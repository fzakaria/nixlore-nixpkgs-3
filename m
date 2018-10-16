From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: init at 1.0
Date: Tue, 16 Oct 2018 09:58:21 +0000
Message-ID: <48482.rc225474230@nixpkgs.nixlore.dev>
In-Reply-To: <48482.patch.1758ef04e868@nixpkgs.nixlore.dev>
References: <48482@nixpkgs.nixlore.dev> <48482.patch.1758ef04e868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48482#discussion_r225474230
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttyplot/default.nix b/pkgs/tools/misc/ttyplot/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ttyplot $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "a simple general purpose plotting utility for tty with data input from stdin.";
> +    homepage = https://github.com/tenox7/ttyplot;
> +    license = "unknown";

It appears to be licensed under the Unlicense. :)
