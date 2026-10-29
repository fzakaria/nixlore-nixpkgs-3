From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 29 Oct 2026 09:19:46 +0000
Message-ID: <576743.rc4410578340@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4410554810@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4410554810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4410578340
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029091946.SUKomf5YepLwX7g2rceR0leHQ6F2tQxRSR4QX1C8nck@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +            )
> +          )
> +          {
> +            gdscript = "sha256-hwI+Pohl3hPsNt2nXWMsvbAPvAqQBkJA4jPDmyi9sfA=";
> +            rpmspec = "sha256-BtQLFMo7ILRfwWN5/ow/GiTrZNOyGljlNosoRDCc8xM=";
> +          }
> +    )
> +  ],

Also the argument is called `grammarsOverlay` that's a list of overlays actually, just noticed.
