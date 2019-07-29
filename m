From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: avoid appending to source code's cargo config
Date: Mon, 29 Jul 2019 12:59:14 +0000
Message-ID: <65385.rc308214862@nixpkgs.nixlore.dev>
In-Reply-To: <65385.patch.92f01f35c1ea@nixpkgs.nixlore.dev>
References: <65385@nixpkgs.nixlore.dev> <65385.patch.92f01f35c1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65385#discussion_r308214862
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -89,6 +81,13 @@ in stdenv.mkDerivation (args // {
>      ''}
>      EOF
>      cat .cargo/config

I wonder why we have this cat actually :)
