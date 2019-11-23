From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 17.0.352 -> 17.5.327
Date: Sat, 23 Nov 2019 23:49:04 +0000
Message-ID: <67983.rc349895978@nixpkgs.nixlore.dev>
In-Reply-To: <67983.patch.4dae865a242a@nixpkgs.nixlore.dev>
References: <67983@nixpkgs.nixlore.dev> <67983.patch.4dae865a242a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67983#discussion_r349895978
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -29,11 +29,11 @@ let
>    license_dir = "~/.config/houdini";
>  in
>  stdenv.mkDerivation rec {
> -  version = "17.0.352";
> +  version = "17.5.327";
>    pname = "houdini-runtime";
>    src = requireFile rec {
>      name = "houdini-${version}-linux_x86_64_gcc6.3.tar.gz";

Still called `...._gcc6.3.tar.gz` with the bump to 17.5 ?
