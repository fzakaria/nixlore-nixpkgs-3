From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPAdes: init at 3.13.1
Date: Sat, 31 Aug 2019 16:07:00 +0000
Message-ID: <63082.rc319728798@nixpkgs.nixlore.dev>
In-Reply-To: <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
References: <63082@nixpkgs.nixlore.dev> <63082.patch.69e480b36c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63082#discussion_r319728798
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spades/default.nix b/pkgs/applications/science/biology/spades/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sourceRoot=''${sourceRoot}/src
> +    echo Source root reset to ''${sourceRoot}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "St. Petersburg genome assembler: assembly toolkit containing various assembly pipelines";
> +    license = licenses.gpl2;
> +    homepage = http://cab.spbu.ru/software/spades/;

Please quote.
