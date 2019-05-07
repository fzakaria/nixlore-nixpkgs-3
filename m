From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-provider-lxd: init at 2019-04-03
Date: Tue, 07 May 2019 02:22:55 +0000
Message-ID: <60706.rc281440428@nixpkgs.nixlore.dev>
In-Reply-To: <60706.rc280991976@nixpkgs.nixlore.dev>
References: <60706@nixpkgs.nixlore.dev> <60706.rc280991976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60706#discussion_r281440428
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/lxd/default.nix b/pkgs/applications/networking/cluster/terraform-providers/lxd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoPackage rec {
> +  name = "terraform-provider-lxd-unstable-${version}";
> +  version = "2019-04-03";
> +  rev = "ed5c4247171d35f012c765c585cd24a44e4f234e";
> +
> +  goPackagePath = "github.com/sl1pm4t/terraform-provider-lxd";
> +
> +  src = fetchgit {

This derivation was auto generated with go2nix. I thought it better not to modify auto generated code
