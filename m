From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: add sassc
Date: Thu, 11 Oct 2018 17:07:52 +0000
Message-ID: <48212.rc224529310@nixpkgs.nixlore.dev>
In-Reply-To: <48212.rc224517374@nixpkgs.nixlore.dev>
References: <48212@nixpkgs.nixlore.dev> <48212.rc224517374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48212#discussion_r224529310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -319,6 +319,10 @@ in
>      dontUseCmakeConfigure = true;
>    };
>  
> +  sassc = attrs: {
> +    nativeBuildInputs = [ rake ];

I don't think so – IIRC rake is only used to compile libsass.
