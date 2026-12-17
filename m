From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:32:36 +0000
Message-ID: <602901.rc4965451790@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.a18b93dd46d2@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.a18b93dd46d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965451790
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217163236.OpZ1_H2ReSs-33FHzf5dd3_5F47Iiy-2kPqcZenFEb0@z>

> diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
> @@ -0,0 +1,45 @@
> [...]
> +        enable = true;
> +        network = "10.1.2.0";
> +        respondToPings = true;
> +        inherit passwordFile;
> +      };
> +    };
> +
> +    client = {

testing multi-client setups would be nice.
