From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-packages: add flask-openid package and dependencies
Date: Thu, 30 Mar 2017 20:37:19 +0000
Message-ID: <24458.rc109031060@nixpkgs.nixlore.dev>
In-Reply-To: <24458.rc108876564@nixpkgs.nixlore.dev>
References: <24458@nixpkgs.nixlore.dev> <24458.rc108876564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24458#discussion_r109031060
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8556,6 +8556,25 @@ in {
>      };
>    };
>  
> +  python-openid = buildPythonPackage rec {

- [x] will do
