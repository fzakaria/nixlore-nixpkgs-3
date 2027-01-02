From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Sat, 02 Jan 2027 10:34:12 +0000
Message-ID: <590718.rc5121950461@nixpkgs.nixlore.dev>
In-Reply-To: <590718.rc5118003494@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev> <590718.rc5118003494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718#discussion_r5121950461
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  setuptools,
> +  litex,
> +  pyyaml,
> +  pytestCheckHook,

Done.
