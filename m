From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 11:09:52 +0000
Message-ID: <23914.rc106139131@nixpkgs.nixlore.dev>
In-Reply-To: <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106139131
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20338,6 +20357,25 @@ in {
>      };
>    };
>  
> +  pyGithub = buildPythonPackage rec {

same here.
