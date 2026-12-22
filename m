From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-mdinclude: fix inline html test
Date: Tue, 22 Dec 2026 12:19:02 +0000
Message-ID: <605916.rc5016969915@nixpkgs.nixlore.dev>
In-Reply-To: <605916.patch.ec49dbceb360@nixpkgs.nixlore.dev>
References: <605916@nixpkgs.nixlore.dev> <605916.patch.ec49dbceb360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605916#discussion_r5016969915
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222121902.5ghj-wZh0CckfJCoXKlhQaGIxzRp8OHJqVjWpYWN8C8@z>

> diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
> @@ -27,6 +27,8 @@ buildPythonPackage rec {
>      hash = "sha256-RHRi6Cy4vmFASiIEIn+SB2nrkj0vV2COMyXzu4goa0w=";
>    };
>  
> +  patches = [ ./fix-inline-html.patch ];

Please link to an upstream issue / PR / ... in a comment here. Ideally fechpatch it from there (if it gets merged quickly).
