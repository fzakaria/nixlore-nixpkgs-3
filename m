From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] XP-PEN G430 Driver: init at 20190820
Date: Sun, 15 Mar 2020 14:02:07 +0000
Message-ID: <76180.rc392676722@nixpkgs.nixlore.dev>
In-Reply-To: <76180.rc386140636@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev> <76180.rc386140636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180#discussion_r392676722
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    libXtst
> +    qt5.qtbase
> +    libglvnd
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  unpackPhase = ''
> +    tar -xzf Linux_Pentablet_V1.3.0.0.tar.gz

Was not aware this was possible, will do :+1:
