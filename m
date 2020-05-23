From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 23 May 2020 22:35:10 +0000
Message-ID: <84243.rc429583395@nixpkgs.nixlore.dev>
In-Reply-To: <84243.patch.01513d9e67a7@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev> <84243.patch.01513d9e67a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#discussion_r429583395
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/comedilib/default.nix b/pkgs/development/libraries/comedilib/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    docbook_xml_dtd_44
> +    docbook_xsl
> +    python3
> +    perl
> +  ];
> +  preConfigure = ''
> +    patchShebangs --build doc/mkref doc/mkdr perl/Comedi.pm
> +  '';

please add a newline here.
