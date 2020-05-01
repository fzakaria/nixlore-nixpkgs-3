From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 13:51:09 +0000
Message-ID: <86471.rc418549391@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418549391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,295 @@
> [...]
> +        ];
> +      };
> +
> +      # Since we want to program the routes that we delegate to the "customer"
> +      # into our routing table we must have a way to gain the required privs.
> +      # This security wrapper will do in our test setup.
> +      #
> +      # DO NOT COPY THIS TO PRODUCTION A IS. Think about it at least twice.

```suggestion
      # DO NOT COPY THIS TO PRODUCTION AS IS. Think about it at least twice.
```
