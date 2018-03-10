From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ht: fix gcc7 compilation
Date: Sat, 10 Mar 2018 14:35:59 +0000
Message-ID: <36753.rc173624017@nixpkgs.nixlore.dev>
In-Reply-To: <36753.patch.672e808dd35c@nixpkgs.nixlore.dev>
References: <36753@nixpkgs.nixlore.dev> <36753.patch.672e808dd35c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36753#discussion_r173624017
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ht/default.nix b/pkgs/applications/editors/ht/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> +  patches = [ ./gcc7.patch ];

Forgot the patch :)
