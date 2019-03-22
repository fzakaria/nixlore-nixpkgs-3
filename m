From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Fri, 22 Mar 2019 11:00:51 +0000
Message-ID: <56411.rc268122530@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc268121829@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc268121829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r268122530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-wrapper/default.nix b/pkgs/build-support/oci-wrapper/default.nix
> @@ -0,0 +1,73 @@
> +{ lib, pkgs, ... }:

I don't think you need the `...` either, since it's `callPackage`d.
