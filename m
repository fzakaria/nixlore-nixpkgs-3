From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Wed, 07 Aug 2019 19:23:59 +0000
Message-ID: <66274.rc311723208@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc311654931@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc311654931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r311723208
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -339,9 +404,29 @@ in {
>        };
>  
>        initialRootPassword = mkOption {

Yeah, I agree. I went with this approach since it seemed like the norm for NixOS modules (like gitea) and this was hinted at in the old PR.
