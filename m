From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 17 Jul 2019 10:10:16 +0000
Message-ID: <61438.rc304322779@nixpkgs.nixlore.dev>
In-Reply-To: <61438.r262928230@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.r262928230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r304322779
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libantlr3cpp/default.nix b/pkgs/development/libraries/libantlr3cpp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp runtime/Cpp/include/* $out/include/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "C++ runtime libraries of ANTLR v3";
> +    homepage = http://www.antlr3.org/;

Please quote.
