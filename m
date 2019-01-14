From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/nano: Generate nanorc if `syntaxHighlight` enabled
Date: Mon, 14 Jan 2019 22:33:16 +0000
Message-ID: <53968.rc247685322@nixpkgs.nixlore.dev>
In-Reply-To: <53968.rc247682120@nixpkgs.nixlore.dev>
References: <53968@nixpkgs.nixlore.dev> <53968.rc247682120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53968#discussion_r247685322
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

Got it. I was just looking for a way to test my changes (for syntax errors at least :laughing:).
