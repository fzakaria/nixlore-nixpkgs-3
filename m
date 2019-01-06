From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding ksh
Date: Sun, 06 Jan 2019 14:07:17 +0000
Message-ID: <53500.rc245509975@nixpkgs.nixlore.dev>
In-Reply-To: <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
References: <53500@nixpkgs.nixlore.dev> <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53500#discussion_r245509975
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/ksh/default.nix b/pkgs/shells/ksh/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "KornShell Command And Programming Language";
> +    longDescription = ''
> +      The KornShell language was designed and developed by David G. Korn at
> +      AT&T Bell Laboratories. It is an interactive command language that
> +      provides access to the UNIX system and to many other systems, on the
> +      many different computers and workstations on which it is implemented.
> +    '';
> +    homepage = http://www.kornshell.com/i;

```suggestion
    homepage = http://www.kornshell.com/;
```
