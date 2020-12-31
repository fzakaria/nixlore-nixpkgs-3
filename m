From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 02:28:43 +0000
Message-ID: <85827.rc550379356@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550379356
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    preCheck = ''
> +      patchShebangs run_tests.sh
> +    '';
> +  };
> +
> +  py-yajl = python27.pkgs.buildPythonPackage rec {
> +    pname = "oil-pyyajl";
> +    version = "unreleased";

Add a date for the commit you're referring to.
