From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 09 Aug 2019 17:05:32 +0000
Message-ID: <65775.rc312569682@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310301296@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310301296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r312569682
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    pytest
> +    pytest-helpers-namespace
> +    pytest_xdist
> +    pytestcov
> +    pytestrunner
> +    python-xmp-toolkit
> +    setuptools
> +  ] ++ runtimeDeps;

I think it's the former. It seems to work how it is now. The only thing I know about at this point is I haven't ever been able to get it this version to work in nix-review but it seems to work when installed. Not sure if that's an issue?
