From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Sun, 15 Dec 2019 21:51:58 +0000
Message-ID: <72353.rc358008690@nixpkgs.nixlore.dev>
In-Reply-To: <72353.rc357439795@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.rc357439795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r358008690
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flammkuchen/default.nix b/pkgs/development/python-modules/flammkuchen/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    scipy
> +    tables
> +    pandas
> +  ];

thanks! committed
