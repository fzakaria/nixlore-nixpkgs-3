From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.2.2
Date: Mon, 30 Jul 2018 09:28:56 +0000
Message-ID: <44192.rc206067921@nixpkgs.nixlore.dev>
In-Reply-To: <44192.patch.9cd7b70a4a0e@nixpkgs.nixlore.dev>
References: <44192@nixpkgs.nixlore.dev> <44192.patch.9cd7b70a4a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44192#discussion_r206067921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, buildGoPackage, consul-ui, fetchFromGitHub }:
> +{ stdenv,  buildGo110Package, consul-ui, fetchFromGitHub }:

`buildGoPackage` is the same as `buildGo110Package` in master.
