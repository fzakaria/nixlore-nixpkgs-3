From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 06:02:20 +0000
Message-ID: <70692.rc332346235@nixpkgs.nixlore.dev>
In-Reply-To: <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev> <70692.patch.be35a5a852cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#discussion_r332346235
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, autoconf, automake, intltool, libtool, pkgconfig }:

```suggestion
{ stdenv, fetchFromGitHub, autoconf, automake, intltool, libtool, pkgconfig }:
```
