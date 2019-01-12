From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Sat, 12 Jan 2019 08:05:46 +0000
Message-ID: <53782.rc247306103@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc246964776@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc246964776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247306103
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sortedcollections
> +    sortedcontainers
> +  ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/jab/bidict;
> +    description = "Efficient, Pythonic bidirectional map data structures and related functionality";
> +    license = licenses.mpl2;

This is actually a special check that ofborg does. The results of the checks can be seen at the bottom of any pr.
