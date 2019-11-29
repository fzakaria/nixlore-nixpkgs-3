From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 29 Nov 2019 22:21:47 +0000
Message-ID: <66254.rc352251521@nixpkgs.nixlore.dev>
In-Reply-To: <66254.rc352242204@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.rc352242204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r352251521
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

It's a version of pythonocc modified by the CadQuery devs and used exclusively (as far as I know) for CadQuery.
