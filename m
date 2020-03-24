From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Tue, 24 Mar 2020 06:14:50 +0000
Message-ID: <83253.rc396921920@nixpkgs.nixlore.dev>
In-Reply-To: <83253.patch.1f1d99260ff3@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.patch.1f1d99260ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r396921920
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -9,12 +9,12 @@
>  with lib;
>  
>  let
> -  version = "3.11.0";
> +  version = "4.1.0";

:heart_eyes:
