From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-mdinclude: fix inline html test
Date: Wed, 23 Dec 2026 09:27:31 +0000
Message-ID: <605916.rc5030420699@nixpkgs.nixlore.dev>
In-Reply-To: <605916.rc5016969915@nixpkgs.nixlore.dev>
References: <605916@nixpkgs.nixlore.dev> <605916.rc5016969915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605916#discussion_r5030420699
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
> @@ -27,6 +27,8 @@ buildPythonPackage rec {
>      hash = "sha256-RHRi6Cy4vmFASiIEIn+SB2nrkj0vV2COMyXzu4goa0w=";
>    };
>  
> +  patches = [ ./fix-inline-html.patch ];

Done. From a quick glance at the repo activity, I'm not sure the PR will get merged quickly.
