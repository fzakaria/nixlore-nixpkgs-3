From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: add criu to path and bash completions, lxc: fix bash completions
Date: Fri, 12 Jul 2019 06:49:18 +0000
Message-ID: <64532.rc302848337@nixpkgs.nixlore.dev>
In-Reply-To: <64532.rc302805111@nixpkgs.nixlore.dev>
References: <64532@nixpkgs.nixlore.dev> <64532.rc302805111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64532#discussion_r302848337
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -67,6 +67,22 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapPythonPrograms
> +

Updated as requested.
