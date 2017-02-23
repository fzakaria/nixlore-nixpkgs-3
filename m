From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial commit of HaLVM support
Date: Thu, 23 Feb 2017 09:09:24 +0000
Message-ID: <23097.rc102667273@nixpkgs.nixlore.dev>
In-Reply-To: <23097@nixpkgs.nixlore.dev>
References: <23097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23097#discussion_r102667273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halvm/bootloader.nix b/pkgs/development/compilers/halvm/bootloader.nix
> @@ -0,0 +1,20 @@
> +{ pkgs ? import <nixpkgs> {} }:

Please import dependencies separate here rather then importing `pkgs`. Same thing for the instances.
