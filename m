From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: add midi support
Date: Fri, 04 Oct 2019 13:46:43 +0000
Message-ID: <69199.rc331509740@nixpkgs.nixlore.dev>
In-Reply-To: <69199.rc331482532@nixpkgs.nixlore.dev>
References: <69199@nixpkgs.nixlore.dev> <69199.rc331482532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69199#discussion_r331509740
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20447,7 +20447,9 @@ in
>  
>    wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
>  
> -  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
> +  sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi {
> +    ruby = ruby_2_4;

Good point, i've added a comment.
