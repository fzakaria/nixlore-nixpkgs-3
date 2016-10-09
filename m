From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 09 Oct 2016 07:09:05 +0000
Message-ID: <18868.rc82516475@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc81447720@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc81447720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r82516475
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    gtk2
> +    pango
> +    cairo
> +    atk
> +    gdk_pixbuf
> +    jasper
> +  ];
> +    libPath = stdenv.lib.makeLibraryPath ([

fixed
