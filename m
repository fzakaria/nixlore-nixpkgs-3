From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriptcommunicator: init at 05.10
Date: Sat, 25 May 2019 22:05:13 +0000
Message-ID: <36747.rc287576290@nixpkgs.nixlore.dev>
In-Reply-To: <36747.rc279207176@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev> <36747.rc279207176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747#discussion_r287576290
X-GitHub-Login: aanderse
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

@bignaux no worries. Just trying to be helpful and promote consistent coding style within nixpkgs.
