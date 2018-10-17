From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 21:26:44 +0000
Message-ID: <48638.rc226100706@nixpkgs.nixlore.dev>
In-Reply-To: <48638.rc226092242@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.rc226092242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226100706
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libite/default.nix b/pkgs/development/libraries/libite/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ fpletz ];
> +    license = with licenses; [ mit isc ];

I'll add them in the next round.
