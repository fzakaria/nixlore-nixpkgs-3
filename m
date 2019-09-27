From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.1.0 -> 3.2.0
Date: Fri, 27 Sep 2019 07:14:32 +0000
Message-ID: <69621.rc328940026@nixpkgs.nixlore.dev>
In-Reply-To: <69621.patch.a9a8dba0d75f@nixpkgs.nixlore.dev>
References: <69621@nixpkgs.nixlore.dev> <69621.patch.a9a8dba0d75f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69621#discussion_r328940026
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -2,8 +2,8 @@
>  
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "3.1.0";
> -  # rev is the 3.1.0 commit, mainly for kustomize version command output
> +  version = "3.2.0";
> +  # rev is the 3.2.0 commit, mainly for kustomize version command output
>    rev = "95f3303493fdea243ae83b767978092396169baf";

We need to change this commit hash too (otherwise the `kustomize version` output will be incoherent)
