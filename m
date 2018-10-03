From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix evaluation problems
Date: Wed, 03 Oct 2018 04:42:09 +0000
Message-ID: <47700.rc222179419@nixpkgs.nixlore.dev>
In-Reply-To: <47700.patch.856fbc8dba94@nixpkgs.nixlore.dev>
References: <47700@nixpkgs.nixlore.dev> <47700.patch.856fbc8dba94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47700#discussion_r222179419
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22155,11 +22155,6 @@ with pkgs;
>      callPackage ../applications/networking/cluster/terraform-providers {}
>    );
>  
> -  terraform-provider-libvirt = callPackage ../applications/networking/cluster/terraform-provider-libvirt {};
> -
> -  terraform-provider-ibm = callPackage ../applications/networking/cluster/terraform-provider-ibm {};

oops, my bad. Thanks for the fix @ryantm
