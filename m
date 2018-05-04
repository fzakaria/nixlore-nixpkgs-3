From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Fri, 04 May 2018 08:56:47 +0000
Message-ID: <39930.rc186023677@nixpkgs.nixlore.dev>
In-Reply-To: <39930@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r186023677
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/z/default.nix b/pkgs/tools/z/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm 644 z.sh $out/share/z.sh
> +    install -Dm 644 z.1 $out/share/man/man1/z.1
> +  '';
> +
> +  meta = {
> +    description = "Tracks your most used directories, based on 'frecency'.";

The dot at the end should be removed.
