From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Tue, 07 Jul 2020 19:14:51 +0000
Message-ID: <78451.rc451086220@nixpkgs.nixlore.dev>
In-Reply-To: <78451.rc451061211@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.rc451061211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r451086220
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper, ... }:

Fixed in most recent version.
