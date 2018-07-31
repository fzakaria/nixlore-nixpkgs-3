From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] browsh: init at 1.4.10
Date: Tue, 31 Jul 2018 09:54:05 +0000
Message-ID: <44251.rc206464928@nixpkgs.nixlore.dev>
In-Reply-To: <44251.patch.135c08592408@nixpkgs.nixlore.dev>
References: <44251@nixpkgs.nixlore.dev> <44251.patch.135c08592408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44251#discussion_r206464928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/browsh/default.nix b/pkgs/applications/networking/browsers/browsh/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, buildGoPackage, fetchurl, fetchFromGitHub, go-bindata, ... }:

`...` is not required.
