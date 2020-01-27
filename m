From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 27 Jan 2020 21:33:11 +0000
Message-ID: <77578.rc371494249@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc365856786@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc365856786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r371494249
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -173,6 +189,15 @@ in
>          '';
>        };
>  
> +      acceptTerms = mkOption {

I don't have a really strong feeling about this. We  were implicitly accepting it before no? This seems to make the behaviour _slightly_ better than before
