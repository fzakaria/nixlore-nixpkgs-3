From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 15:12:33 +0000
Message-ID: <589177.rc4721014210@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4721014210
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127151233.sfgStknlB3ZTwy3Bp1y2WpBe5M4f20T99A-qRN-56mo@z>

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "rpgframework";
> +    rev = "${finalAttrs.version}";
> +    hash = "sha256-1saqFKaUVDcH4BPvZrmxcvb1GN/4OG+32U1m97n60Vc=";
> +  };
> +
> +  mvnHash = "sha256-ClITqfTazkch+G7RuD1xpnc9216zIJdSegi2nS/pvPA=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

This doesn't seem to be used, so why is it here?
