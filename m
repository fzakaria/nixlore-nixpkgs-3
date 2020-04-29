From: "Lynty" <Lynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helmsman: init at 3.3.0
Date: Wed, 29 Apr 2020 19:21:16 +0000
Message-ID: <86328.rc417554205@nixpkgs.nixlore.dev>
In-Reply-To: <86328.rc417498089@nixpkgs.nixlore.dev>
References: <86328@nixpkgs.nixlore.dev> <86328.rc417498089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86328#discussion_r417554205
X-GitHub-Login: Lynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildGoModule, fetchFromGitHub, ... }:
> +
> +let version = "3.3.0"; in

Thank you for your review 😊
