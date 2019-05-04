From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] home-assistant: add sonos component dependencies
Date: Sat, 04 May 2019 09:47:33 +0000
Message-ID: <60853.rc280975935@nixpkgs.nixlore.dev>
In-Reply-To: <60853.r233729969@nixpkgs.nixlore.dev>
References: <60853@nixpkgs.nixlore.dev> <60853.r233729969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60853#discussion_r280975935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # Need to override pytest-conv to an old version
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/amelchio/pysonos;
> +    description = "A SoCo fork with fixes for Home Assistant.";
> +    license = lib.licenses.mit;
> +  };

`maintainers` is missing
