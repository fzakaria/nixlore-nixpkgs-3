From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: init at 1.7.0
Date: Sat, 16 Mar 2019 08:26:56 +0000
Message-ID: <56622.rc266194190@nixpkgs.nixlore.dev>
In-Reply-To: <56622.patch.3039cfcfde63@nixpkgs.nixlore.dev>
References: <56622@nixpkgs.nixlore.dev> <56622.patch.3039cfcfde63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56622#discussion_r266194190
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl, libsodium, Security }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shaodowsocks-rust";

```suggestion
  pname = "shadowsocks-rust";
```
