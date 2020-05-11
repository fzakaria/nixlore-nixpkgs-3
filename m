From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: 0.3.0 -> 0.4.1
Date: Mon, 11 May 2020 15:12:09 +0000
Message-ID: <87594.rc423112394@nixpkgs.nixlore.dev>
In-Reply-To: <87594.patch.d2b532a0d929@nixpkgs.nixlore.dev>
References: <87594@nixpkgs.nixlore.dev> <87594.patch.d2b532a0d929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87594#discussion_r423112394
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -1,51 +1,52 @@
> [...]
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      homepage = "https://github.com/Cloudef/bemenu";
>      description = "Dynamic menu library and client program inspired by dmenu";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ thiagokokada ];
> +    maintainers = with maintainers; [ thiagokokada lheckemann ];

Can you remove me from maintainer list? I don't have interest to maintain this package anymore.
