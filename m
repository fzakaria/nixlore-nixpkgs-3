From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Mon, 02 Mar 2020 15:00:26 +0000
Message-ID: <79925.rc386443654@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc386440404@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc386440404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r386443654
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-store-gcs-proxy.nix b/nixos/tests/nix-store-gcs-proxy.nix
> @@ -0,0 +1,23 @@
> [...]
> +      bar = {
> +        address = "localhost:5555";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()

OK, I dropped the whole file.
