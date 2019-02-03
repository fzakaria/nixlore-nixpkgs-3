From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: add extraConfig option
Date: Sun, 03 Feb 2019 02:21:06 +0000
Message-ID: <53502.rc253284995@nixpkgs.nixlore.dev>
In-Reply-To: <53502.rc245872774@nixpkgs.nixlore.dev>
References: <53502@nixpkgs.nixlore.dev> <53502.rc245872774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53502#discussion_r253284995
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -91,6 +89,16 @@ in
>          '';
>        };
>  
> +      extraConfig = mkOption {

I support that recommendation, but why not file it as its own feature request, since it can apply to many other modules? I fail to understand why it's crucial for this one.
