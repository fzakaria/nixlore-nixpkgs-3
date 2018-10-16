From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.1 -> 1.4
Date: Tue, 16 Oct 2018 22:22:15 +0000
Message-ID: <48570.rc225727650@nixpkgs.nixlore.dev>
In-Reply-To: <48570.patch.10a4860883ab@nixpkgs.nixlore.dev>
References: <48570@nixpkgs.nixlore.dev> <48570.patch.10a4860883ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48570#discussion_r225727650
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
> @@ -3,15 +3,15 @@
> [...]
> -    owner = "projectatomic";
> +    owner = "containers";
>      repo = "buildah";
> -    sha256 = "0pc7bzcaafrz56glygzhnbilgaz4ca2kmklw8njfgamffbw4d54p";
> +    sha256 = "0b9pfi22qcqyp0im8vp02ibrwd49ghgi64d5l98z01cj52n2j2dz";
>    };
> -  goPackagePath = "github.com/projectatomic/buildah";
> +  goPackagePath = "github.com/containers/buildah";

`meta.homepage` should be changed as well.
