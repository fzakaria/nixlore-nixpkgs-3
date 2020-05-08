From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: switch to buildGoModule
Date: Fri, 08 May 2020 06:57:24 +0000
Message-ID: <86378.rc421976662@nixpkgs.nixlore.dev>
In-Reply-To: <86378.rc421851189@nixpkgs.nixlore.dev>
References: <86378@nixpkgs.nixlore.dev> <86378.rc421851189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86378#discussion_r421976662
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/cri-o/default.nix b/pkgs/applications/virtualization/cri-o/default.nix
> @@ -28,8 +28,7 @@ buildGoPackage rec {
>      rev = "v${version}";
>      sha256 = "142flmv54pj48rjqkd26fbxrcbx2cv6pdmrc33jgyvn6r99zliah";
>    };
> -
> -  outputs = [ "out" "man" ];

Alright, readded it.
