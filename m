From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Sat, 10 Aug 2019 22:27:59 +0000
Message-ID: <62708.rc312716810@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc308089698@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc308089698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r312716810
X-GitHub-Login: ktor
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

Thank you, I'll try that when back from holiday (mid August).
