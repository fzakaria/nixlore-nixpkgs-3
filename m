From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi-cli: Init at 1.1.1
Date: Thu, 22 Nov 2018 13:59:52 +0000
Message-ID: <50892.rc235735343@nixpkgs.nixlore.dev>
In-Reply-To: <50892.rc235579624@nixpkgs.nixlore.dev>
References: <50892@nixpkgs.nixlore.dev> <50892.rc235579624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50892#discussion_r235735343
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-cli/default.nix b/pkgs/applications/video/kodi-cli/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, pkgs, curl, bash, jq, youtube-dl, gnome3, ...}:

Since https://github.com/NixOS/nixpkgs/pull/49398 it is enough to write
```
pname = "kodi-cli";
version = "1.1.1";
```
