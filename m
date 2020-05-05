From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Tue, 05 May 2020 11:16:09 +0000
Message-ID: <86900.rc420033090@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.da08b22e1aa4@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.da08b22e1aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r420033090
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -87,7 +87,6 @@ in
>              datadir = /var/lib/mysql
>              bind-address = 127.0.0.1
>              port = 3336
> -            plugin-load-add = auth_socket.so

Is `auth_socket.so` now included?
