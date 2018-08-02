From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Thu, 02 Aug 2018 04:28:07 +0000
Message-ID: <43720.rc207098657@nixpkgs.nixlore.dev>
In-Reply-To: <43720.rc203285783@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev> <43720.rc203285783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#discussion_r207098657
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/aleju/imgaug;
> +    description = "Image augmentation for machine learning experiments";
> +    license = licenses.mit;

This is done!
