From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Don't use xclip from PATH
Date: Mon, 31 Jul 2017 22:48:58 +0000
Message-ID: <27818.rc130482256@nixpkgs.nixlore.dev>
In-Reply-To: <27818.patch.d06bd380e9b0@nixpkgs.nixlore.dev>
References: <27818@nixpkgs.nixlore.dev> <27818.patch.d06bd380e9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27818#discussion_r130482256
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -47,6 +47,11 @@ buildRustPackage rec {
>      pkgconfig

We can probably remove xclip from buildInputs. I don't think it's used at build time.
