From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Sun, 23 Feb 2020 20:06:52 +0000
Message-ID: <75772.rc383034273@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc383028397@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc383028397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383034273
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, go, fetchurl }:
> +
> +stdenv.mkDerivation rec {

I'm not familiar with the Go ecosystem and just copied what I've found at https://github.com/jgoerzen/nncp
