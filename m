From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutable user eval test
Date: Sun, 12 Nov 2017 20:52:29 +0000
Message-ID: <31034.rc150423044@nixpkgs.nixlore.dev>
In-Reply-To: <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
References: <31034@nixpkgs.nixlore.dev> <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31034#discussion_r150423044
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -114,6 +114,8 @@ in
>  
>        permitRootLogin = mkOption {
>          default = "prohibit-password";
> +        # When changing the allowed types, you must also update

s/the allowed types/the allowed values/
