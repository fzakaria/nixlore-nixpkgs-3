From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kepubify: init at 2.3.3
Date: Mon, 16 Sep 2019 09:39:54 +0000
Message-ID: <68871.rc324584021@nixpkgs.nixlore.dev>
In-Reply-To: <68871.patch.e2489b5c41cb@nixpkgs.nixlore.dev>
References: <68871@nixpkgs.nixlore.dev> <68871.patch.e2489b5c41cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68871#discussion_r324584021
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kepubify/default.nix b/pkgs/applications/misc/kepubify/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Converts epubs to kepubs";
> +    homepage = https://pgaskin.net/kepubify/;
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with stdenv.lib.maintainers; [ jacobdillon ];

```suggestion
    maintainers = with maintainers; [ jacobdillon ];
```
