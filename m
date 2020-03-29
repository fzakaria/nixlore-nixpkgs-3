From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sun, 29 Mar 2020 09:48:32 +0000
Message-ID: <82860.rc399772822@nixpkgs.nixlore.dev>
In-Reply-To: <82860.rc399722260@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.rc399722260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399772822
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ gtk3 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp flips $out/bin/flips
> +  '';
> +
> +  meta = with stdenv.lib; {

Done.
