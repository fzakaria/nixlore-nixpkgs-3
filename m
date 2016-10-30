From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitterBootstrap3: init at 3.3.7
Date: Sun, 30 Oct 2016 18:11:31 +0000
Message-ID: <19852.rc85665452@nixpkgs.nixlore.dev>
In-Reply-To: <19852.rc85650332@nixpkgs.nixlore.dev>
References: <19852@nixpkgs.nixlore.dev> <19852.rc85650332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19852#discussion_r85665452
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/twitter-bootstrap/v3.nix b/pkgs/development/web/twitter-bootstrap/v3.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir $out
> +    cp -r * $out/
> +  '';
> +
> +  meta = {

I won’t add myself. But help yourself. :)
