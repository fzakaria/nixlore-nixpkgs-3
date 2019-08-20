From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] out-of-tree: init at 1.0.1
Date: Tue, 20 Aug 2019 23:53:54 +0000
Message-ID: <67136.rc315950761@nixpkgs.nixlore.dev>
In-Reply-To: <67136.rc315947410@nixpkgs.nixlore.dev>
References: <67136@nixpkgs.nixlore.dev> <67136.rc315947410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67136#discussion_r315950761
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/out-of-tree/default.nix b/pkgs/development/tools/out-of-tree/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoPackage rec {
> +  name = "out-of-tree-${version}";
> +  version = "1.0.1";
> +  rev = "v${version}";
> +
> +  buildInputs = [ qemu docker ];
> +
> +  goPackagePath = "code.dumpstack.io/tools/out-of-tree";

fixed
