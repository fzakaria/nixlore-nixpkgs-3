From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 16:16:13 +0000
Message-ID: <44086.rc251042315@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251042315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,194 @@
> [...]
> +      default = "localhost";
> +      description = "Server listening address.";
> +    };
> +
> +    port = mkOption {
> +      type = types.int;
> +      default = 28981;
> +      description = "Server port.";

```suggestion
      description = "Server port to listen on.";
```

just for consistency.
