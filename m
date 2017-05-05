From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.phpserialize: init at 1.3
Date: Fri, 05 May 2017 06:57:51 +0000
Message-ID: <25521.rc114940043@nixpkgs.nixlore.dev>
In-Reply-To: <25521.rc114933140@nixpkgs.nixlore.dev>
References: <25521@nixpkgs.nixlore.dev> <25521.rc114933140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25521#discussion_r114940043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8833,6 +8833,27 @@ in {
>      };
>    };
>  
> +  phpserialize = buildPythonPackage rec {

they will be moved eventually (on update for instance).
