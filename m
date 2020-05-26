From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 26 May 2020 20:46:20 +0000
Message-ID: <72699.rc430697982@nixpkgs.nixlore.dev>
In-Reply-To: <72699.rc430623486@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.rc430623486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r430697982
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkvm/default.nix b/pkgs/os-specific/linux/lkvm/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchgit, libbfd, zlib, libaio, glibc }:
> +
> +stdenv.mkDerivation {
> +  name = "lkvm";
> +  version = "2019-10-2525";

Indeed, does not do releases. Updated with date of latest commit. Hope it is fine. Solved all the other requests.
