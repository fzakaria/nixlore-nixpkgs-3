From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Tue, 07 Aug 2018 22:50:30 +0000
Message-ID: <44446.rc208409328@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207740562@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207740562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r208409328
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -20,45 +20,45 @@ let
> [...]
>    ];
>  
>    meta = with stdenv.lib; {
>      homepage = https://matrix.org;
>      description = "Matrix reference homeserver";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ ralith roblabla ekleog ];
> +    maintainers = [ maintainers.ralith maintainers.roblabla ];

Sorry, I made this branch quite some time ago and I must have messed this up when rebasing to a recent nixpkgs master.
