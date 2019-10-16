From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Wed, 16 Oct 2019 23:00:28 +0000
Message-ID: <71247.rc335746392@nixpkgs.nixlore.dev>
In-Reply-To: <71247@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#discussion_r335746392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atheme/default.nix b/pkgs/servers/atheme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A set of services for IRC networks";
> +    homepage = https://atheme.github.io/;
> +    license = stdenv.lib.licenses.isc;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = [ stdenv.lib.maintainers.leo60228 ];

```suggestion
    maintainers = with maintainers; [ leo60228 ];
```
