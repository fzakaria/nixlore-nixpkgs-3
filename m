From: "AtkinsChang" <AtkinsChang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: avoid appending to source code's cargo config
Date: Tue, 30 Jul 2019 07:51:22 +0000
Message-ID: <65385.rc308579219@nixpkgs.nixlore.dev>
In-Reply-To: <65385.rc308214862@nixpkgs.nixlore.dev>
References: <65385@nixpkgs.nixlore.dev> <65385.rc308214862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65385#discussion_r308579219
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -89,6 +81,13 @@ in stdenv.mkDerivation (args // {
>      ''}
>      EOF
>      cat .cargo/config

removed :)
