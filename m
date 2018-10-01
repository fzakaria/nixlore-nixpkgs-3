From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: 1.0.0 -> 1.0.3
Date: Mon, 01 Oct 2018 18:27:48 +0000
Message-ID: <47607.rc221710266@nixpkgs.nixlore.dev>
In-Reply-To: <47607.patch.1cfe58e82278@nixpkgs.nixlore.dev>
References: <47607@nixpkgs.nixlore.dev> <47607.patch.1cfe58e82278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47607#discussion_r221710266
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-rotate-key/default.nix b/pkgs/tools/admin/aws-rotate-key/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    goPackagePath = "github.com/Fullscreen/aws-rotate-key";
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "Fullscreen";
>      repo = "aws-rotate-key";
> -    sha256 = "13q7rns65cj8b4i0s75dbswijpra9z74b462zribwfjdm29by5k1";
> +    sha256 = "0pcdnp1i88wxbxjj9cwpxasa785wc1nd6iy54sb12i95alxc4r3ml";

you seem to have an extra `l` at the end of the sha256, the correct sha is `0pcdnp1i88wxbxjj9cwpxasa785wc1nd6iy54sb12i95alxc4r3m`
