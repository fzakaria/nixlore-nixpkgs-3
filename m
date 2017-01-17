From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: add share dir to pathsToLink
Date: Tue, 17 Jan 2017 21:39:11 +0000
Message-ID: <21957.rc96516933@nixpkgs.nixlore.dev>
In-Reply-To: <21957.rc96516641@nixpkgs.nixlore.dev>
References: <21957@nixpkgs.nixlore.dev> <21957.rc96516641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21957#discussion_r96516933
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oh-my-zsh/default.nix b/pkgs/shells/oh-my-zsh/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1adgj0p4c8aq9rpkv33k8ra69922vfkjw63b666i66v6zr0s8znp";
>    };
>  
> +  environment.pathsToLink = [ "/share/oh-my-zsh" ];

http://nixos.org/nixos/options.html#pathstolink
