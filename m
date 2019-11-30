From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sat, 30 Nov 2019 17:30:04 +0000
Message-ID: <74032.rc352295378@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc352217035@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc352217035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352295378
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/resolv.nix b/nixos/tests/resolv.nix
> @@ -0,0 +1,77 @@
> [...]
> +      192.0.2.2 host-dual.example.net
> +      2001:db8::2:1 host-dual.example.net
> +      2001:db8::2:2 host-dual.example.net
> +    '';
> +  };
> +
> +  testScript = let
> +    getaddrinfo_py = pkgs.writeScript "getaddrinfo.py" ''

I'll give it a shot.
