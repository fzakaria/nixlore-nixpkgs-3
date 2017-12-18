From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: update source
Date: Mon, 18 Dec 2017 05:35:04 +0000
Message-ID: <32725.rc157403758@nixpkgs.nixlore.dev>
In-Reply-To: <32725.rc157333928@nixpkgs.nixlore.dev>
References: <32725@nixpkgs.nixlore.dev> <32725.rc157333928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32725#discussion_r157403758
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fribidi/default.nix b/pkgs/development/libraries/fribidi/default.nix
> @@ -1,22 +1,26 @@
> [...]
> +
> +  # Configure script checks for glib, but it is only used for tests.
>  
>    outputs = [ "out" "devdoc" ];
>  
>    meta = with stdenv.lib; {
> -    homepage = http://fribidi.org/;
> +    homepage = https://github.com/fribidi/fribidi/;

Fixed!
