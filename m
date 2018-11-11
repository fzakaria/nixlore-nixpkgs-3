From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incron: added nixos test to ensure expected behaviour
Date: Sun, 11 Nov 2018 01:33:46 +0000
Message-ID: <50210.rc232471615@nixpkgs.nixlore.dev>
In-Reply-To: <50210.rc232470635@nixpkgs.nixlore.dev>
References: <50210@nixpkgs.nixlore.dev> <50210.rc232470635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50210#discussion_r232471615
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incron.nix b/nixos/tests/incron.nix
> @@ -0,0 +1,52 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:
> +
> +{
> +  name = "incron";
> +  meta = [ lib.maintainers.aanderse ];

That is what I originally thought too, but then I saw this...

https://github.com/NixOS/nixpkgs/commit/2380f6a4faa57c6b91fed26c496e1c8ca5d91982#diff-e8c90503ae54b74ba0326db099bc68ff

What am I missing?
