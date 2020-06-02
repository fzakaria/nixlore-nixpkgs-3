From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsf2flac: init at 0.1Rev54
Date: Tue, 02 Jun 2020 20:06:19 +0000
Message-ID: <74845.rc434145389@nixpkgs.nixlore.dev>
In-Reply-To: <74845.patch.d557de50338e@nixpkgs.nixlore.dev>
References: <74845@nixpkgs.nixlore.dev> <74845.patch.d557de50338e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74845#discussion_r434145389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dsf2flac/default.nix b/pkgs/applications/audio/dsf2flac/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, boost, flac, id3lib, pkgconfig
> +, taglib, zlib }:
> +
> +stdenv.mkDerivation rec {
> +

```suggestion
```
