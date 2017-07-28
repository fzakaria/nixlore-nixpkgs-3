From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 3.3.0 -> 3.5.0
Date: Fri, 28 Jul 2017 15:47:50 +0000
Message-ID: <27707.rc130122785@nixpkgs.nixlore.dev>
In-Reply-To: <27707.rc130071112@nixpkgs.nixlore.dev>
References: <27707@nixpkgs.nixlore.dev> <27707.rc130071112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27707#discussion_r130122785
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2352,6 +2352,28 @@ in {
>      };
>    };
>  
> +  html5-parser = buildPythonPackage rec {

Done.
