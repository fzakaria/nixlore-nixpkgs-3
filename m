From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 02 May 2020 15:09:43 +0000
Message-ID: <79370.rc418969482@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc376572520@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc376572520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r418969482
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -16,25 +110,40 @@ in {
>            '';
>          };
>  
> -        base = mkOption {

Keeping it there for now, it can be useful for 3rd party repositories containing overlays.
