From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: init at 3.7.1
Date: Sat, 04 Feb 2017 07:10:40 +0000
Message-ID: <22426.rc99461400@nixpkgs.nixlore.dev>
In-Reply-To: <22426.patch.7d3db4f49109@nixpkgs.nixlore.dev>
References: <22426@nixpkgs.nixlore.dev> <22426.patch.7d3db4f49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22426#discussion_r99461400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    icon = "squirrel-sql";
> +  };
> +
> +  meta = {
> +    description = "Universal SQL Client";
> +    homepage = http://squirrel-sql.sourceforge.net/;
> +    license = stdenv.lib.licenses.lgpl21;
> +    platforms = [ "i686-linux" "x86_64-linux" ];

Is java not compile once, run everywhere?

```
platforms = stdenv.lib.platforms.linux;
```
