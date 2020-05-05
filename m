From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: update module configuration
Date: Tue, 05 May 2020 10:44:15 +0000
Message-ID: <86290.rc420017566@nixpkgs.nixlore.dev>
In-Reply-To: <86290.rc419984736@nixpkgs.nixlore.dev>
References: <86290@nixpkgs.nixlore.dev> <86290.rc419984736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86290#discussion_r420017566
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -61,9 +61,9 @@ in
>        network_dir = "/etc/cni/net.d/"
>  
>        [crio.runtime]
> -      conmon = "${pkgs.conmon}/bin/conmon"

Fixed :+1:
