From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 17:17:58 +0000
Message-ID: <48378.rc225000848@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc224995239@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc224995239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225000848
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -47,10 +47,10 @@ python3Packages.buildPythonApplication rec {
>  
>    crossFile = writeTextDir "cross-file.conf" ''
>      [binaries]

This is in my branch for testing; currently the tree is broken without it. See #48239.
