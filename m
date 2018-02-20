From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 2017-10-29 -> 1.11.0
Date: Tue, 20 Feb 2018 22:03:50 +0000
Message-ID: <35240.rc169475217@nixpkgs.nixlore.dev>
In-Reply-To: <35240.patch.156dc7603084@nixpkgs.nixlore.dev>
References: <35240@nixpkgs.nixlore.dev> <35240.patch.156dc7603084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35240#discussion_r169475217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -35,23 +35,23 @@ rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      pushd $out/bin
>      mv rustup-init rustup
> -    for link in cargo rustc rustdoc rust-gdb rust-lldb; do
> +    for link in cargo rustc rustdoc rust-gdb rust-lldb rls rustfmt cargo-fmt; do

cc @steveeJ
