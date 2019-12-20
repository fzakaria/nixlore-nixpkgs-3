From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/sshd: disable openFirewall by default
Date: Fri, 20 Dec 2019 19:52:10 +0000
Message-ID: <75454.rc360548724@nixpkgs.nixlore.dev>
In-Reply-To: <75454.rc360120173@nixpkgs.nixlore.dev>
References: <75454@nixpkgs.nixlore.dev> <75454.rc360120173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75454#discussion_r360548724
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -160,7 +160,7 @@ in
>  
>        openFirewall = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

I've made the change anyway.
