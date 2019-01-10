From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Thu, 10 Jan 2019 23:57:06 +0000
Message-ID: <53782.rc246964776@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.bffc32260ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246964776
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

```suggestion
    license = licenses.mpl20;
```

This will fix eval. Licenses attrs can be seen https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix
