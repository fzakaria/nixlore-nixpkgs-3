From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [stable/17.09] yara: 3.6.0 -> 3.6.3 (fixes CVE-2017-11328)
Date: Wed, 22 Nov 2017 01:20:22 +0000
Message-ID: <31919.rc152447252@nixpkgs.nixlore.dev>
In-Reply-To: <31919.patch.7df39d5eed3b@nixpkgs.nixlore.dev>
References: <31919@nixpkgs.nixlore.dev> <31919.patch.7df39d5eed3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31919#discussion_r152447252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -1,18 +1,18 @@
> -{ stdenv, fetchFromGitHub, autoconf, automake, libtool, pcre
> +{ stdenv, fetchpatch, fetchFromGitHub, autoconf, automake, libtool, pcre

You add `fetchpatch` and don't use it.
