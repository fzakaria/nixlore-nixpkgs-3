From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Wed, 18 Jul 2018 08:18:00 +0000
Message-ID: <43720.rc203289066@nixpkgs.nixlore.dev>
In-Reply-To: <43720.rc203282228@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev> <43720.rc203282228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#discussion_r203289066
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    scipy
> +    scikitimage
> +    opencv3
> +    six
> +    dask
> +  ];
> +
> +  doCheck = false;

This is due to segmentation fault. And there being no tests?
