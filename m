From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 19:33:20 +0000
Message-ID: <66274.rc311726626@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311654931@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311654931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311726626
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -339,9 +404,29 @@ in {
>        };
>  
>        initialRootPassword = mkOption {

You're entirely correct it is the norm for NixOS modules and this needs to be fixed! I'm hoping to remove a bunch of these options before `19.09`.
