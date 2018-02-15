From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpica-tools: init at 20180209
Date: Thu, 15 Feb 2018 00:13:19 +0000
Message-ID: <34883.rc168351473@nixpkgs.nixlore.dev>
In-Reply-To: <34883.rc168030382@nixpkgs.nixlore.dev>
References: <34883@nixpkgs.nixlore.dev> <34883.rc168030382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34883#discussion_r168351473
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "acpidump"
> +    "acpiexec"
> +    "acpihelp"
> +    "acpinames"
> +    "acpixtract"
> +  ];
> +
> +  buildInputs = [ bison flex ];

Thanks, fixed.
