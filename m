From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Tue, 30 Jul 2019 21:48:51 +0000
Message-ID: <62708.rc308958753@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc308089698@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc308089698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308958753
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    gdk_pixbuf
> +    qt4
> +    bzip2
> +  ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +  dontPatchElf = true;

What about `dontStrip`?
