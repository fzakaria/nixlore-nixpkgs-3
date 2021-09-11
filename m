From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitute: init at 0
Date: Sat, 11 Sep 2021 22:02:24 +0000
Message-ID: <73712.rc706696584@nixpkgs.nixlore.dev>
In-Reply-To: <73712.rc706695183@nixpkgs.nixlore.dev>
References: <73712@nixpkgs.nixlore.dev> <73712.rc706695183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73712#discussion_r706696584
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -420,6 +420,8 @@ in
>  
>    srcOnly = args: callPackage ../build-support/src-only args;
>  
> +  substitute = callPackage ../build-support/substitute/substitute.nix { };

ah, didn't catch that. I can just push a quick fix if you don't mind a direct push
