From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fparser: init at 4.5.1
Date: Thu, 09 Apr 2020 11:53:34 +0000
Message-ID: <84654.rc406150651@nixpkgs.nixlore.dev>
In-Reply-To: <84654.patch.c9f63b192ea8@nixpkgs.nixlore.dev>
References: <84654@nixpkgs.nixlore.dev> <84654.patch.c9f63b192ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84654#discussion_r406150651
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fparser/default.nix b/pkgs/applications/science/electronics/fparser/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "fparser";
> +    rev = "a59e1f51e32096bfe2a0a2640d5dffc7ae6ba37b";
> +    sha256 = "0wayml1mlyi922gp6am3fsidhzsilziksdn5kbnpcln01h8555ad";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  enableParallelBuilding = true;

This becomes redundant once you add `cmake`. I'd link the section in the manual, but the website seems to be down atm... :disappointed:
