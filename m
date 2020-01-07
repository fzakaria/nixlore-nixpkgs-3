From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.crc32c: init at 2.0
Date: Tue, 07 Jan 2020 23:24:55 +0000
Message-ID: <77283.rc364000497@nixpkgs.nixlore.dev>
In-Reply-To: <77283.rc363998833@nixpkgs.nixlore.dev>
References: <77283@nixpkgs.nixlore.dev> <77283.rc363998833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77283#discussion_r364000497
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "ICRAR";
> +    repo  = pname;
> +    rev   = "v${version}";
> +    sha256 = "15x1sj23n50qdjmi8mjq5wgf5jfn1yv78vjc59wplvl0s50w2dnk";
> +  };
> +
> +  meta = {
> +    inherit (src.meta) homepage;

Done.
