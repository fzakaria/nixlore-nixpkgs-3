From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 13:49:51 +0000
Message-ID: <23914.rc106168627@nixpkgs.nixlore.dev>
In-Reply-To: <23914.rc106139072@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.rc106139072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106168627
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5063,6 +5063,26 @@ in {
>      };
>    };
>  
> +  python-jose = buildPythonPackage rec {

@Mic92 Thanks for your quick review. OK. I've check the new policy, and moved them to /development/python-modules/ directory.
