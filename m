From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylightning: init at 0.0.7.3
Date: Thu, 31 Mar 2022 19:57:27 +0000
Message-ID: <68311.rc839970153@nixpkgs.nixlore.dev>
In-Reply-To: <68311.patch.0cb04c9b4f93@nixpkgs.nixlore.dev>
References: <68311@nixpkgs.nixlore.dev> <68311.patch.0cb04c9b4f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68311#discussion_r839970153
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylightning/default.nix b/pkgs/development/python-modules/pylightning/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A Python client library for clightning";
> +    homepage = https://github.com/ElementsProject/lightning;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jb55 ];
> +  };
> +

```suggestion
```
Why the extra whitespace at the end? The start doesn't have it either.
