From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 1.0.9 -> 1.0.10
Date: Tue, 27 Nov 2018 16:48:38 +0000
Message-ID: <51069.rc236752283@nixpkgs.nixlore.dev>
In-Reply-To: <51069.rc236738503@nixpkgs.nixlore.dev>
References: <51069@nixpkgs.nixlore.dev> <51069.rc236738503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51069#discussion_r236752283
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -3,9 +3,9 @@
> [...]
>  buildGoPackage rec {
>    name = "kustomize-${version}";
> -  version = "1.0.9";
> -  # rev is the 1.0.8 commit, mainly for kustomize version command output
> -  rev = "ec86b30d2b01a8fa62e645f024f26bfea5dcd30d";
> +  version = "1.0.10";
> +  # rev is the 1.0.10 commit, mainly for kustomize version command output
> +  rev = "383b3e798b7042f8b7431f93e440fb85631890a3";

@c0bw3b it's to populate the `gitCommit` field of the `version` output (as the published releases)
