From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Sat, 08 Sep 2018 22:18:54 +0000
Message-ID: <32823.rc216142079@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r216142079
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -306,6 +306,7 @@
>        ceph = 288;
>        duplicati = 289;
>        monetdb = 290;
> +      tuntox = 291;

Are you sure you need the user to be a specific ID? It usually isn't necessary since the system can assign user IDs.
