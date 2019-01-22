From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 15:51:58 +0000
Message-ID: <54466.rc249840169@nixpkgs.nixlore.dev>
In-Reply-To: <54466.rc249831423@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev> <54466.rc249831423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#discussion_r249840169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit version;
> +    pname = "aiohttp_socks";
> +    sha256 = "0473702jk66xrgpm28wbdgpnak4v0dh2qmdjw7ky7hf3lwwqkggf";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  # Checks needs internet access

Indeed, it is. Sorry.
