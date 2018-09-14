From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.27 -> 1.29
Date: Fri, 14 Sep 2018 13:50:16 +0000
Message-ID: <46647.rc217719415@nixpkgs.nixlore.dev>
In-Reply-To: <46647.patch.ffafe959ee30@nixpkgs.nixlore.dev>
References: <46647@nixpkgs.nixlore.dev> <46647.patch.ffafe959ee30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46647#discussion_r217719415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -28,6 +28,9 @@ rustPlatform.buildRustPackage rec {
>  
>    LIBGIT2_SYS_USE_PKG_CONFIG=1;
>  
> +  # fixes: the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel

Do they build there own rustc also with rust-nightly?
