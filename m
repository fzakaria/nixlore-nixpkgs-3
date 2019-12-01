From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperopt: init at 0.2.2
Date: Sun, 01 Dec 2019 15:12:12 +0000
Message-ID: <74783.rc352351887@nixpkgs.nixlore.dev>
In-Reply-To: <74783.rc352347101@nixpkgs.nixlore.dev>
References: <74783@nixpkgs.nixlore.dev> <74783.rc352347101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74783#discussion_r352351887
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperopt/default.nix b/pkgs/development/python-modules/hyperopt/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    };
> +
> +    meta = with stdenv.lib; {
> +      homepage = "https://github.com/hyperopt/hyperopt";
> +      description = "Hyperopt is a Python library for serial and parallel optimization over awkward search spaces";
> +      license = {
> +        fullName = "Copyright (c) 2013, James Bergstra All rights reserved.";
> +        url = "https://raw.githubusercontent.com/hyperopt/hyperopt/c903de979e50f844130dcc08107038f95e87a061/LICENSE.txt";

Thanks, I wasn't really sure.
