From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Tue, 12 May 2020 09:58:36 +0000
Message-ID: <86957.rc423612546@nixpkgs.nixlore.dev>
In-Reply-To: <86957.rc423366241@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev> <86957.rc423366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#discussion_r423612546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -45,7 +51,7 @@ buildGoPackage rec {
>      description = "Trezor address/account balance backend";
>      homepage = "https://github.com/trezor/blockbook";
>      license = licenses.agpl3;
> -    maintainers = with maintainers; [ mmahut ];
> +    maintainers = with maintainers; [ mmahut maintainers."1000101" ];

Maybe we should only allow maintainer names that can be safely expressed as variables in nix.
