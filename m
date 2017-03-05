From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.0.0-r23 -> 1.0.6
Date: Sun, 05 Mar 2017 20:32:49 +0000
Message-ID: <23460.rc104323573@nixpkgs.nixlore.dev>
In-Reply-To: <23460.rc104308956@nixpkgs.nixlore.dev>
References: <23460@nixpkgs.nixlore.dev> <23460.rc104308956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23460#discussion_r104323573
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,36 +1,37 @@
> [...]
> -    makeWrapper
>    ];
>  
> -  # TODO: is the generation of this wrapper truly/still needed?
> -  # I don't have a non-NixOS system, so I cannot verify this, but shouldn't
> -  # libpython know where to find its modules? (the path is for example in
> -  # its Sys-module).
> -  postInstall =

Great, thanks for the confirmation!
