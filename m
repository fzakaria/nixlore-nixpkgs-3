From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: init at v1.6
Date: Fri, 07 Dec 2018 21:10:01 +0000
Message-ID: <51612.rc239947114@nixpkgs.nixlore.dev>
In-Reply-To: <51612.patch.ef5161984c7b@nixpkgs.nixlore.dev>
References: <51612@nixpkgs.nixlore.dev> <51612.patch.ef5161984c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51612#discussion_r239947114
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "0lws5xpzkcmv0gc7vi8pgnymin02dq4gw0zb41jfzq0vbljxxl14";
> +  };
> +
> +  buildInputs = [
> +    which
> +    python
> +    php71
> +    php72

Does it actually need 7.1 and 7.2?
