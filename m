From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Sat, 28 Mar 2020 17:08:15 +0000
Message-ID: <83488.rc399685455@nixpkgs.nixlore.dev>
In-Reply-To: <83488.rc399680814@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev> <83488.rc399680814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#discussion_r399685455
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
> @@ -94,6 +94,44 @@ let
>          ''
>        );
>  
> +    assertOutputs = { name, crateArgs, expectedFiles, output? null }:

I am all for docs! I added some (push still outstanding).
