From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 08:30:13 +0000
Message-ID: <45364.rc211179033@nixpkgs.nixlore.dev>
In-Reply-To: <45364.patch.e0151085a434@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev> <45364.patch.e0151085a434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#discussion_r211179033
X-GitHub-Login: timokau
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

@symphorien do you remember what you meant by that?
