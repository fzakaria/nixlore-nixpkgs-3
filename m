From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Sun, 30 Jun 2019 15:14:19 +0000
Message-ID: <63863.rc298838712@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298307970@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298307970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298838712
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,36 @@
> +{ pkgs, lib, buildGoModule, fetchFromGitHub }:

Fixed.
