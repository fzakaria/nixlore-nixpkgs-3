From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptask: init at 1.0.0
Date: Fri, 24 Feb 2017 10:21:25 +0000
Message-ID: <23062.rc102914775@nixpkgs.nixlore.dev>
In-Reply-To: <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
References: <23062@nixpkgs.nixlore.dev> <23062.patch.ea27b15d0e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23062#discussion_r102914775
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ptask/default.nix b/pkgs/applications/misc/ptask/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, pkgconfig, makeWrapper, gtk3, json_c, taskwarrior }:

You have taskwarrior here in the input of the function, but not in any buildinputs.
