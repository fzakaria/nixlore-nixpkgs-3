From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: upgrade to 0.104.1, add support for zwave/zha adapters, add various python modules for components
Date: Fri, 17 Jan 2020 19:45:55 +0000
Message-ID: <77883.rc368106741@nixpkgs.nixlore.dev>
In-Reply-To: <77883.patch.e384a70f3c2e@nixpkgs.nixlore.dev>
References: <77883@nixpkgs.nixlore.dev> <77883.patch.e384a70f3c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77883#discussion_r368106741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "flux_led";
> +  version = "0.22";
> +
> +  nativeBuildInputs = [  ];
> +  buildInputs = [  ];
> +

remove if not needed please
