From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Thu, 07 May 2020 11:02:37 +0000
Message-ID: <82753.rc421419954@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc406789937@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc406789937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r421419954
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,159 @@
> [...]
> +      type = types.attrs;
> +      default = {
> +        database = {
> +          unix_socket = "/var/run/mysqld/mysqld.sock";
> +          host = "localhost";
> +          database = "engelsystem";
> +          username = "engelsystem";
> +          password = "";

I'm not sure if I understand, what has nixpkgs to do with the options of engelsystem? how does it set it as a default?
