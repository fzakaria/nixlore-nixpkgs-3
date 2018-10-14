From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 14:42:24 +0000
Message-ID: <48378.rc224995239@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.787b44f5a228@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.787b44f5a228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224995239
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -47,10 +47,10 @@ python3Packages.buildPythonApplication rec {
>  
>    crossFile = writeTextDir "cross-file.conf" ''
>      [binaries]

787b44f5a228ae7a765b6aa79fd67f42b73087f0 accidentally sneaked in?
