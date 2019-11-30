From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Sat, 30 Nov 2019 06:15:05 +0000
Message-ID: <66254.rc352269151@nixpkgs.nixlore.dev>
In-Reply-To: <66254.rc352242204@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.rc352242204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r352269151
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery/default.nix b/pkgs/development/python-modules/cadquery/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +, libGL
> +, libGLU
> +, libX11
> +, six
> +}:
> +
> +let 
> +  pythonocc-core-cadquery = stdenv.mkDerivation {

@adisbladis, knowing that, are you satisfied pythonocc-core-cadquery should not be exposed in pythonPackages? If so I'll mark this as resolved.
