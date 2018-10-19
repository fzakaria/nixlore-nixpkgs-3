From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backports misc. fixes for the new ofborg eval time checks
Date: Fri, 19 Oct 2018 07:18:37 +0000
Message-ID: <48692.rc226552733@nixpkgs.nixlore.dev>
In-Reply-To: <48692.patch.9dc7c3191a0e@nixpkgs.nixlore.dev>
References: <48692@nixpkgs.nixlore.dev> <48692.patch.9dc7c3191a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48692#discussion_r226552733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21963,11 +21962,6 @@ with pkgs;
>      callPackage ../applications/networking/cluster/terraform-providers {}
>    );
>  
> -  terraform-provider-libvirt = callPackage ../applications/networking/cluster/terraform-provider-libvirt {};
> -
> -  terraform-provider-ibm = callPackage ../applications/networking/cluster/terraform-provider-ibm {};
> -
> -

Where did those go?
