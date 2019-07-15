From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Many packages from SciPy sprints important to numpy, scipy, numba, matplotlib
Date: Mon, 15 Jul 2019 17:51:47 +0000
Message-ID: <64751.rc303559029@nixpkgs.nixlore.dev>
In-Reply-To: <64751.rc303542451@nixpkgs.nixlore.dev>
References: <64751@nixpkgs.nixlore.dev> <64751.rc303542451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64751#discussion_r303559029
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drms/default.nix b/pkgs/development/python-modules/drms/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    python -m drms.tests

Fixed. and stoping to add package haha. It's too easy with python-package-init
