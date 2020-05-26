From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 26 May 2020 18:33:53 +0000
Message-ID: <72699.rc430623615@nixpkgs.nixlore.dev>
In-Reply-To: <72699.r418570343@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.r418570343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r430623615
X-GitHub-Login: ajs124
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
> +
> +  src = fetchgit {
> +    url = https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git;

please quote this url
