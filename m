From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 06:36:43 +0000
Message-ID: <85827.rc550409333@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550379356@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550379356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550409333
X-GitHub-Login: abathur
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

done in b0d38949a05
