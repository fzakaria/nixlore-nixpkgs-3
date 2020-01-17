From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saldl: init at 40
Date: Fri, 17 Jan 2020 22:02:01 +0000
Message-ID: <77851.rc368154614@nixpkgs.nixlore.dev>
In-Reply-To: <77851.rc368062208@nixpkgs.nixlore.dev>
References: <77851@nixpkgs.nixlore.dev> <77851.rc368062208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77851#discussion_r368154614
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/saldl/default.nix b/pkgs/tools/networking/saldl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    docbook_xsl
> +    libxml2
> +    libxslt
> +  ];
> +
> +  buildInputs = [ curl libevent ];
> +
> +  wafConfigureFlags = [ "--saldl-version ${version} --no-werror" ];

Fixed.
