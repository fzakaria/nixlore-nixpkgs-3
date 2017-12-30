From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 15:51:53 +0000
Message-ID: <33148.rc159124437@nixpkgs.nixlore.dev>
In-Reply-To: <33148.rc159124181@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.rc159124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159124437
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -0,0 +1,67 @@
> [...]
> +    inherit (attrs) version src;
> +
> +    name = "${toolName}-${version}";
> +
> +    meta = with stdenv.lib; {
> +      homepage = http://bitscope.com/software/;
> +      license = licenses.unfree;
> +      platforms = [ "i686-linux" "x86_64-linux" ];

I just took it out. Not sure at all and if it isn't supported anymore I don't see the point keeping it there :wink:. Thanks for pointing that out.
