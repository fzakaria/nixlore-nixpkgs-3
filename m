From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/nano: Generate nanorc if `syntaxHighlight` enabled
Date: Mon, 14 Jan 2019 22:26:50 +0000
Message-ID: <53968.rc247683487@nixpkgs.nixlore.dev>
In-Reply-To: <53968.rc247682120@nixpkgs.nixlore.dev>
References: <53968@nixpkgs.nixlore.dev> <53968.rc247682120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53968#discussion_r247683487
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -2,6 +2,7 @@
>  
>  let
>    cfg = config.programs.nano;
> +  LF = "\n"

Thanks! I noticed that too just a moment ago while running `nix-shell -p nox --run "nox-review wip"` but I am still waiting for it to complete... and I have no idea what it is doing.
