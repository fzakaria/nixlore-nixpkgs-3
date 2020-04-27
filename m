From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 27 Apr 2020 18:30:11 +0000
Message-ID: <85810.rc416051118@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc416020967@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc416020967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r416051118
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, setuptools
> +, unicorn
> +, wasm
> +, wrapt
> +, pkgs
> +}:
> +
> +let z3 = pkgs.z3;

I've tried `pythonPackages.z3` but couldn't get `z3` binary on the PATH.
