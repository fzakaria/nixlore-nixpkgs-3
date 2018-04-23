From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Mon, 23 Apr 2018 07:08:02 +0000
Message-ID: <34066.rc183293149@nixpkgs.nixlore.dev>
In-Reply-To: <34066.rc165810139@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev> <34066.rc165810139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#discussion_r183293149
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/3/default.nix b/pkgs/development/interpreters/python/pypy/3/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +let
> +  majorVersion = "5.10";
> +  minorVersion = "1";
> +  minorVersionSuffix = "";
> +  pythonVersion = "3.5";
> +  version = "${majorVersion}.${minorVersion}${minorVersionSuffix}";
> +  libPrefix = "pypy${pythonVersion}";
> +  sitePackages = "site-packages";

That doesn’t work (see main comment thread).
