From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #85694
Date: Thu, 21 May 2020 20:55:35 +0000
Message-ID: <87985.rc428909480@nixpkgs.nixlore.dev>
In-Reply-To: <87985.rc427723115@nixpkgs.nixlore.dev>
References: <87985@nixpkgs.nixlore.dev> <87985.rc427723115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87985#discussion_r428909480
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -41,6 +41,7 @@ in buildPythonApplication rec {
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit (xorg) xkeyboardconfig;

Wait did my answer not post?

The patch references it at line 28
