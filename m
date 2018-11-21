From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Wed, 21 Nov 2018 23:44:19 +0000
Message-ID: <50898.rc235568038@nixpkgs.nixlore.dev>
In-Reply-To: <50898.patch.36d851408130@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.patch.36d851408130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235568038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +         libjack2
> +	 alsaLib
> +    	pkgconfig 
> +    ];
> +
> +  runtimeDeps = [
> +    python36Packages.decorator
> +  ];

This should be removed.
