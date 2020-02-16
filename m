From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jftui: init at 0.2.2
Date: Sun, 16 Feb 2020 16:18:39 +0000
Message-ID: <80276.rc379914835@nixpkgs.nixlore.dev>
In-Reply-To: <80276.patch.643a5b481c03@nixpkgs.nixlore.dev>
References: <80276@nixpkgs.nixlore.dev> <80276.patch.643a5b481c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80276#discussion_r379914835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jftui/default.nix b/pkgs/applications/video/jftui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      url = "https://github.com/Aanok/jftui/commit/d63996b8bc0d2ac4b04c5de4169bc7f8ec9b2a30.patch";
> +      sha256 = "1d595mkzgx3carq2cykxpvmf5klgdlyaq94fk9wj8812yswqlsr7";
> +    })
> +  ];
> +
> +  buildInputs = [
> +    clang
> +    pkg-config

pkg-config should be in nativeBuildInptus
