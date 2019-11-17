From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lwt4:_4.2.1_=E2=86=92_4.4.0?=
Date: Sun, 17 Nov 2019 09:57:42 +0000
Message-ID: <73356.rc347127346@nixpkgs.nixlore.dev>
In-Reply-To: <73356.patch.159c8ad6a33b@nixpkgs.nixlore.dev>
References: <73356@nixpkgs.nixlore.dev> <73356.patch.159c8ad6a33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73356#discussion_r347127346
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt/4.x.nix b/pkgs/development/ocaml-modules/lwt/4.x.nix
> @@ -1,28 +1,23 @@
> [...]
> +    sha256 = "1l97zdcql7y13fhaq0m9n9xvxf712jg0w70r72fvv6j49xm4nlhi";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace lwt.opam \
> -    --replace 'version: "dev"' 'version: "${version}"'
> -  '';
> -

What makes it safe to remove this patch?
