From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-server: 2.0.11 -> 2.0.12
Date: Sun, 01 Dec 2019 18:09:38 +0000
Message-ID: <74613.rc352362245@nixpkgs.nixlore.dev>
In-Reply-To: <74613.patch.4095c7958895@nixpkgs.nixlore.dev>
References: <74613@nixpkgs.nixlore.dev> <74613.patch.4095c7958895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74613#discussion_r352362245
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
> @@ -18,10 +18,10 @@ buildGoModule rec {
>      owner = "gotify";
>      repo = "server";
>      rev = "v${version}";
> -    sha256 = "0zrylyaxy1cks1wlzyf0di8in2braj4pfriyqa24vipwrlnhvgs6";
> +    sha256 = "0pkws83ymmlxcdxadb1w6rmibw84vzhx9xrhxc6b1rjncb80l0kk";

the version in this file should get bumped as well, I think you're running into a caching issue if this passes locally
