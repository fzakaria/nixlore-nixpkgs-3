From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: 0.2.0 -> 0.3.0
Date: Wed, 09 May 2018 07:15:19 +0000
Message-ID: <40206.rc186949688@nixpkgs.nixlore.dev>
In-Reply-To: <40206.patch.97263dfb9286@nixpkgs.nixlore.dev>
References: <40206@nixpkgs.nixlore.dev> <40206.patch.97263dfb9286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40206#discussion_r186949688
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -2,24 +2,24 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      description = "A cat(1) clone with syntax highlighting and Git integration";
>      homepage    = https://github.com/sharkdp/bat;
> -    license     = licenses.mit;
> -    maintainers = [];
> +    license     = with licenses; [ asl20 /* or */ mit ];
> +    maintainers = with maintainers; [ gywedir ];

dywedir*
