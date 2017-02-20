From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Mon, 20 Feb 2017 20:16:17 +0000
Message-ID: <22944.rc102086699@nixpkgs.nixlore.dev>
In-Reply-To: <22944.rc102078627@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev> <22944.rc102078627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#discussion_r102086699
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sql/default.nix b/pkgs/development/python-modules/python-sql/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    sha256 = "0xik939sxqfqqbpgcsnfjnws692bjip32khgwhq1ycphfy7df3h2";
> +  };
> +  meta = {
> +    homepage = "http://python-sql.tryton.org/";
> +    description = "A library to write SQL queries in a pythonic way";
> +    maintainers = with lib.maintainers; [ johbo ];
> +    license = lib.licenses.bsd3;
> +    platform = lib.platforms.all;

then I'll better remove it
