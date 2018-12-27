From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Thu, 27 Dec 2018 15:12:21 +0000
Message-ID: <52201.rc244170659@nixpkgs.nixlore.dev>
In-Reply-To: <52201.rc242530674@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.rc242530674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r244170659
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Find the nearest xterm 256 color index for an RGB";
> +    homepage = https://github.com/magarcia/python-x256;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Scriptkiddi ];
> +    platforms = platforms.unix;

```suggestion
```
