From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:17:24 +0000
Message-ID: <44571.rc208122083@nixpkgs.nixlore.dev>
In-Reply-To: <44571.rc208121049@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.rc208121049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208122083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # Wants to connect to MySQL
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Pure Python MySQL Client";
> +    homepage = https://github.com/PyMySQL/PyMySQL;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.fridh maintainers.kalbasit ];

Yes, he's the main python maintainer but probably does not particularly maintain this package.
