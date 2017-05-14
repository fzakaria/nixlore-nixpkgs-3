From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Sun, 14 May 2017 08:09:40 +0000
Message-ID: <25744.rc116374878@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.e386b7f1e904@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.e386b7f1e904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116374878
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sampledatahelper/default.nix b/pkgs/development/python-modules/django-sampledatahelper/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "1795zg73lajcsfyd8i8cprb2v93d4csifjnld6bfnya90ncsbl4n";
> +  };
> +
> +  preBuild = ''
> +    rm tests/*
> +  '';
> +
> +  doCheck = false;

include a comment explaining why you disable the tests
