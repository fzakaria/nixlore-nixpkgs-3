From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.6 -> 1.13.7, go_1_12: 1.12.15 -> 1.12.16
Date: Mon, 03 Feb 2020 18:24:04 +0000
Message-ID: <78991.rc374263034@nixpkgs.nixlore.dev>
In-Reply-To: <78991.patch.1092ba6d1adb@nixpkgs.nixlore.dev>
References: <78991@nixpkgs.nixlore.dev> <78991.patch.1092ba6d1adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78991#discussion_r374263034
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -30,11 +30,11 @@ in
> [...]
>    pname = "go";
> -  version = "1.13.6";
> +  version = "1.13.7";
>  
>    src = fetchurl {
>      url = "https://dl.google.com/go/go${version}.src.tar.gz";
> -    sha256 = "03220q6n4wlpmz6zz3mw48kl3pjxia6pxdvf03wbqh6w9favxrda";
> +    sha256 = "1x21kfpzfkvmqd42pan6nl862m7jjl4niqxxpcgm46awbz645bg4";

This commit should be `go_1_13: 1.13.6 -> 1.13.7`, please rebase and force-push.
