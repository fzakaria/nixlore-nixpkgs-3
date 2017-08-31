From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nexus
Date: Thu, 31 Aug 2017 19:55:49 +0000
Message-ID: <28797.rc136433056@nixpkgs.nixlore.dev>
In-Reply-To: <28797.patch.044321b58049@nixpkgs.nixlore.dev>
References: <28797@nixpkgs.nixlore.dev> <28797.patch.044321b58049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28797#discussion_r136433056
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch b/pkgs/development/tools/repository-managers/nexus/nexus-bin.patch
> @@ -0,0 +1,60 @@
> +--- nexus-3.5.1-02/bin/nexus	2017-08-18 17:51:08.000000000 +0200
> ++++ nexus	2017-08-31 12:41:01.271475645 +0200
> +@@ -1,4 +1,4 @@
> +-#!/bin/sh
> ++#!/nix/store/axldd4qjamb2c1lgi7d6k3s51qyy4610-bash-4.4-p12/bin/sh

please use `patchShebangs .` during the patch phase
