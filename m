From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] agate: 1.2.2 -> 1.5.5
Date: Mon, 13 Feb 2017 20:26:59 +0000
Message-ID: <22689.rc100889621@nixpkgs.nixlore.dev>
In-Reply-To: <22689.patch.1d9aa3d6608a@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev> <22689.patch.1d9aa3d6608a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689#discussion_r100889621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -144,14 +160,36 @@ in {
>        maintainers = with maintainers; [ vrthra ];
>      };
>  
> +    doCheck = false;

please include a comments explaining why you disabled the tests
