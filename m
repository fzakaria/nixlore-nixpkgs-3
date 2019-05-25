From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sat, 25 May 2019 17:43:04 +0000
Message-ID: <36747.rc287570277@nixpkgs.nixlore.dev>
In-Reply-To: <36747.rc279207176@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.rc279207176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r287570277
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rev = "Release_05_10";
> +    sha256 = "0v6lh5di5pxkqklp3iyvdqmr7w66c7xdd1r8lkk43sh7w7jnbvc9";
> +  };
> +
> +  sourceRoot = "source/ScriptCommunicator";
> +
> +  buildPhase = ''
> +    cd DeleteFolder/DeleteFolder

i don't have time to make a perfect recipe for this bugging tool. I improve derivation on new release, time to time. Better is the enemy of good.
