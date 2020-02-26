From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 26 Feb 2020 14:15:53 +0000
Message-ID: <79925.rc384517980@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc382030675@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc382030675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r384517980
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-store-gcs-proxy.nix b/nixos/tests/nix-store-gcs-proxy.nix
> @@ -0,0 +1,29 @@
> [...]
> +        address = "localhost:5555";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    # the nix-store-gcs-proxy executable needs valid credentials to be

Yeah, I think we have been setting the bar of acceptance too high and it's unfair to @mrkkrp
