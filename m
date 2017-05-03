From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 13:08:04 +0000
Message-ID: <25426.rc114538848@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114458003@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114458003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114538848
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -0,0 +1,240 @@
> +{ cfg }: {

they are generated, yaml -> json -> nix
yaml files are from here
https://github.com/kubernetes/kubernetes/tree/master/cluster/addons

will add instructions...
