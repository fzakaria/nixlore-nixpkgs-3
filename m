From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: optionally (on by default) check nix.conf can be read
Date: Wed, 02 May 2018 11:58:21 +0000
Message-ID: <39407.rc185471883@nixpkgs.nixlore.dev>
In-Reply-To: <39407.patch.fa1d1eec6e5e@nixpkgs.nixlore.dev>
References: <39407@nixpkgs.nixlore.dev> <39407.patch.fa1d1eec6e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39407#discussion_r185471883
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -349,6 +353,13 @@ in
>          '';
>        };
>  
> +      checkConfig = mkOption {

What's the use case for this option? When would you want to disable this check?
