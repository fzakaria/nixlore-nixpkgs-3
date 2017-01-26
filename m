From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 17:34:27 +0000
Message-ID: <16654.rc98047154@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97974925@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97974925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98047154
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -169,7 +169,7 @@ in
>           ${cfg.extraInit}
>  
>           # The setuid wrappers override other bin directories.

I do think that's a good idea, comment-debt is as bad as tech-debt. Thank you for pointing this out.
