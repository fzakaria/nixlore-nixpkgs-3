From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Fri, 06 Sep 2019 21:09:05 +0000
Message-ID: <45364.rc321911110@nixpkgs.nixlore.dev>
In-Reply-To: <45364.rc211179033@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev> <45364.rc211179033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#discussion_r321911110
X-GitHub-Login: symphorien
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

If xcas works as is on darwin, you can just remove the comment.
