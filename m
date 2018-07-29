From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Sun, 29 Jul 2018 11:22:02 +0000
Message-ID: <44148.rc205969800@nixpkgs.nixlore.dev>
In-Reply-To: <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r205969800
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # I'm thinking this may break unaware users just adding javacard-devkit to their env
> +
> +
> +    # TODO (question for the reviewer): I'm not sure this belongs here, but given
> +    # the very few information on the net assume a hand-downloaded sdk…? Maybe in the
> +    # manual instead… but noone I know thinks of reading the manual upon installing
> +    # a package? Anyway, just pick a place (including /dev/null) and I'll try to
> +    # move these instructions to there :)

Maybe `longDescription` in `meta`?
