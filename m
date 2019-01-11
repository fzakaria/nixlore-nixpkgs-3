From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 03:20:48 +0000
Message-ID: <53782.rc246994186@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc246964776@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc246964776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246994186
X-GitHub-Login: jbaum98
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

Weird, it's been building fine for me locally.
