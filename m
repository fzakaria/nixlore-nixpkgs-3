From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 13:14:14 +0000
Message-ID: <34761.rc167223789@nixpkgs.nixlore.dev>
In-Reply-To: <34761.rc167222663@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.rc167222663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167223789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5810,6 +5816,10 @@ in {
>  
>    paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
>  
> +  papis = callPackage ../applications/office/papis { };
> +
> +  papis-python-rofi = callPackage ../development/python-modules/papis-python-rofi { };

Ah, I see. papis-python-rofi seems to be a fork of python-rofi. Then it's all right like that,
