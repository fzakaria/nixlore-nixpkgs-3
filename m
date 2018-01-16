From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:39:39 +0000
Message-ID: <33903.rc161688230@nixpkgs.nixlore.dev>
In-Reply-To: <33903.r89015035@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.r89015035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161688230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/cjson/default.nix b/pkgs/development/lua-modules/cjson/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    src = fetchurl {
> +      url = "http://www.kyne.com.au/~mark/software/download/lua-cjson-2.1.0.tar.gz";
> +      sha256 = "0y67yqlsivbhshg8ma535llz90r4zag9xqza5jx0q7lkap6nkg2i";
> +    };
> +
> +    preBuild = ''
> +      cd ..
> +      ls

Should be removed.
