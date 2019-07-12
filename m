From: "pradyuman" <pradyuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpcui: init at 0.2.0
Date: Fri, 12 Jul 2019 01:46:56 +0000
Message-ID: <64644.rc302801095@nixpkgs.nixlore.dev>
In-Reply-To: <64644.rc302798898@nixpkgs.nixlore.dev>
References: <64644@nixpkgs.nixlore.dev> <64644.rc302798898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64644#discussion_r302801095
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpcui/default.nix b/pkgs/tools/networking/grpcui/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  version = "0.2.0";
> +  name = "grpcui-${version}";

Wow nice! I had no idea about this.
