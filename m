From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding ksh
Date: Sun, 06 Jan 2019 14:21:45 +0000
Message-ID: <53500.rc245510410@nixpkgs.nixlore.dev>
In-Reply-To: <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
References: <53500@nixpkgs.nixlore.dev> <53500.patch.f2addd1dc596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53500#discussion_r245510410
X-GitHub-Login: joachifm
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

This url is 404; I exppect it should be http://www.kornshell.com/info/, but perhaps linking to the github page is more appropriate, given that's where you'll find actually up-to-date information about the package.
