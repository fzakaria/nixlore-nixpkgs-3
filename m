From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.6.4 -> git-2020-01-16
Date: Fri, 17 Jan 2020 15:39:30 +0000
Message-ID: <77836.rc367998957@nixpkgs.nixlore.dev>
In-Reply-To: <77836.rc367937835@nixpkgs.nixlore.dev>
References: <77836@nixpkgs.nixlore.dev> <77836.rc367937835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77836#discussion_r367998957
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -1,37 +1,40 @@
> -{ stdenv, fetchFromGitHub, kernel, libdrm }:
> +{ stdenv, fetchFromGitHub, fetchgit, fetchpatch, kernel, libdrm }:

fixed.
