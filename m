From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Thu, 22 Aug 2019 17:48:37 +0000
Message-ID: <67243.rc316807404@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r316807404
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wformat"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "
> +    A generic dynamo implementation for different k-v storage engines

I would just move the description into a single line.
`description = "A generic dynamo implementation for different k-v storage engines";`
