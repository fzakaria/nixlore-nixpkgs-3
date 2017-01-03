From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.11.30 -> 1.11.35
Date: Tue, 03 Jan 2017 22:51:20 +0000
Message-ID: <21611.rc94501046@nixpkgs.nixlore.dev>
In-Reply-To: <21611.patch.998db6c0ddb5@nixpkgs.nixlore.dev>
References: <21611@nixpkgs.nixlore.dev> <21611.patch.998db6c0ddb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21611#discussion_r94501046
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1543,12 +1541,12 @@ in {
> [...]
> -    };
> -  };
> +        homepage = https://aws.amazon.com/cli/;
> +        description = "Unified tool to manage your AWS services";
> +        license = stdenv.lib.licenses.asl20;
> +        maintainers = with maintainers; [ muflax ];
> +    };           
> +  };

Looks like a few more whitespace errors, then I'll merge :)
