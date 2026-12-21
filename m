From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 17:17:18 +0000
Message-ID: <605578.rc5005109190@nixpkgs.nixlore.dev>
In-Reply-To: <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.patch.7145e497817d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5005109190
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221171718.4odRB9CpMUQFNzUZyJ0fv668CLhEw79s5FKN_KP8xc4@z>

> diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +        '';
> +  };
> +
> +  meta = {
> +    description = "CLI tool to create and publish data-driven documents";
> +    homepage = "https://stencila.io";
> +    mainProgram = "stencila";
> +    license = lib.licenses.asl20;

There are multiple licenses, https://github.com/stencila/stencila/tree/main/LICENSES
