From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.nimfa: init at 1.3.1
Date: Tue, 16 Jan 2018 12:38:39 +0000
Message-ID: <33918.rc161744393@nixpkgs.nixlore.dev>
In-Reply-To: <33918.rc161718096@nixpkgs.nixlore.dev>
References: <33918@nixpkgs.nixlore.dev> <33918.rc161718096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33918#discussion_r161744393
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, numpy
> +, scipy
> +, matplotlib
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

Python packages shouldn't have a `name`?
