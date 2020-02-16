From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.7.1 -> 5.8
Date: Sun, 16 Feb 2020 09:46:29 +0000
Message-ID: <80227.rc379889822@nixpkgs.nixlore.dev>
In-Reply-To: <80227.patch.83f3aa011370@nixpkgs.nixlore.dev>
References: <80227@nixpkgs.nixlore.dev> <80227.patch.83f3aa011370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80227#discussion_r379889822
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -15,16 +15,9 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/zsh/zsh-${version}.tar.xz";
> -    sha256 = "1s3yww0mzgvpc48kp0x868mm3gbna42sbgzya0nknj0x5hn2jq3j";
> +    sha256 = "09yyaadq738zlrnlh1hd3ycj1mv3q5hh4xl1ank70mjnqm6bbi6w";
>    };
>  
> -  patches = [

:+1:
