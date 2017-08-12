From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 20170502 -> 20170724
Date: Sat, 12 Aug 2017 19:19:03 +0000
Message-ID: <27872.rc132824962@nixpkgs.nixlore.dev>
In-Reply-To: <27872.patch.7d9272859299@nixpkgs.nixlore.dev>
References: <27872@nixpkgs.nixlore.dev> <27872.patch.7d9272859299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27872#discussion_r132824962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "freerdp-git-${version}";
> -  version = "20170502";
> +  version = "20170724";

how about changing to `2.0.0-rc0`?
