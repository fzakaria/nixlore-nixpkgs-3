From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeek: 2.5.5 -> 3.0.0
Date: Tue, 01 Oct 2019 21:17:48 +0000
Message-ID: <70046.rc330280400@nixpkgs.nixlore.dev>
In-Reply-To: <70046.patch.7ed57e7c700d@nixpkgs.nixlore.dev>
References: <70046@nixpkgs.nixlore.dev> <70046.patch.7ed57e7c700d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70046#discussion_r330280400
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchurl, cmake, flex, bison, openssl, libpcap, perl, zlib, file, curl

`perl` should not be necessary.
