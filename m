From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose custom Rust registry versions
Date: Thu, 15 Jun 2017 15:30:45 +0000
Message-ID: <26582.rc122233940@nixpkgs.nixlore.dev>
In-Reply-To: <26582.rc122078811@nixpkgs.nixlore.dev>
References: <26582@nixpkgs.nixlore.dev> <26582.rc122078811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26582#discussion_r122233940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
> @@ -21,7 +22,7 @@ let
>  
>  in
>  
> -runCommand "rustRegistry-${version}-${builtins.substring 0 7 rev}" { inherit src; } ''

I think just to save visual space.
