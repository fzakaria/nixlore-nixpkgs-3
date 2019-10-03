From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Fixup some glib/gtk vala FTBFS
Date: Thu, 03 Oct 2019 19:26:12 +0000
Message-ID: <70344.rc331211966@nixpkgs.nixlore.dev>
In-Reply-To: <70344.rc331210262@nixpkgs.nixlore.dev>
References: <70344@nixpkgs.nixlore.dev> <70344.rc331210262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70344#discussion_r331211966
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/font-manager/default.nix b/pkgs/applications/misc/font-manager/default.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation rec {
>      "-Ddisable_pycompile=true"
>    ];
>  
> +  patches = [
> +    ./fix-build-vala-0.46.patch

Yep, forgot about that useful functionality :+1:
