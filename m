From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-beam: 2.77.0 -> 2.79.0
Date: Mon, 28 Dec 2026 11:49:44 +0000
Message-ID: <608023.rc5073548117@nixpkgs.nixlore.dev>
In-Reply-To: <608023.patch.15d3f0b84c29@nixpkgs.nixlore.dev>
References: <608023@nixpkgs.nixlore.dev> <608023.patch.15d3f0b84c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608023#discussion_r5073548117
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -106,16 +114,24 @@ buildPythonPackage (finalAttrs: {
> [...]
>      yapf
>    ];
>  
> +  pythonRelaxBuildSystem = [
> +    "distlib"
> +    "grpcio-tools"
> +    "mypy-protobuf"
> +  ];

TIL, i thought that PR was stalled O.o
