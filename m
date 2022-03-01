From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 01 Mar 2022 19:57:00 +0000
Message-ID: <48762.rc817096112@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.0a86bcc96891@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.0a86bcc96891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r817096112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -281,6 +281,8 @@
>    ./services/backup/btrbk.nix
>    ./services/backup/duplicati.nix
>    ./services/backup/duplicity.nix
> +  ./services/backup/burp.nix
> +  ./services/backup/crashplan.nix

That looks wrong
