From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: init at 0.5.3
Date: Mon, 02 Sep 2019 22:21:10 +0000
Message-ID: <67960.rc320051277@nixpkgs.nixlore.dev>
In-Reply-To: <67960.r282710505@nixpkgs.nixlore.dev>
References: <67960@nixpkgs.nixlore.dev> <67960.r282710505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67960#discussion_r320051277
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastel-rs/default.nix b/pkgs/tools/misc/pastel-rs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "pastel-rs";

```suggestion
```
The name will automatically be set by the pname and version.
