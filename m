From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 15:03:40 +0000
Message-ID: <45364.rc211295671@nixpkgs.nixlore.dev>
In-Reply-To: <45364.rc211179033@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev> <45364.rc211179033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#discussion_r211295671
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -91,7 +91,8 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      ## xcas is buildable on darwin but there are specific instructions I could
>      ## not test
> -    platforms = platforms.linux;
> +    ## ^^ not sure what this means

Yeah that was a note that I wanted to discuss that comment above about `xcas`
