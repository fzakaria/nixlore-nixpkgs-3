From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sat, 03 Aug 2019 00:51:24 +0000
Message-ID: <65775.rc310331884@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310301296@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310301296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310331884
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

Removed it there. I had to add it to checkInputs to make the tests work when they are enabled. Is that expected?
