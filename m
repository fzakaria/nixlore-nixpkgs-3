From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Sat, 25 Jan 2020 12:21:31 +0000
Message-ID: <78351.rc370930721@nixpkgs.nixlore.dev>
In-Reply-To: <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r370930721
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +        example = "example.com";
> +        description = "The domain name to join (base DN)";
> +      };
> +
> +      userName = mkOption {
> +        type = str;
> +        example = "admin@example.com";
> +        description = "The domain user name (bind DN)";

Missing period.
