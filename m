From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 07 Feb 2020 19:54:21 +0000
Message-ID: <79370.rc376578079@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc376572520@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc376572520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r376578079
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -16,25 +110,40 @@ in {
>            '';
>          };
>  
> -        base = mkOption {

Do we even need this option? In what case would it make sense to use something different from `config.boot.kernelPackages.kernel` here?
