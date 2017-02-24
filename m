From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptask: init at 1.0.0
Date: Fri, 24 Feb 2017 14:56:31 +0000
Message-ID: <23062.rc102956573@nixpkgs.nixlore.dev>
In-Reply-To: <23062.rc102914775@nixpkgs.nixlore.dev>
References: <23062@nixpkgs.nixlore.dev> <23062.rc102914775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23062#discussion_r102956573
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ptask/default.nix b/pkgs/applications/misc/ptask/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, pkgconfig, makeWrapper, gtk3, json_c, taskwarrior }:

It appears in the call to `wrapProgram` as it is a run-time dependency.
