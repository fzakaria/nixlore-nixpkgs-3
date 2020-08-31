From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] robustirc-bridge: init at 1.8
Date: Mon, 31 Aug 2020 07:11:26 +0000
Message-ID: <83780.rc479939011@nixpkgs.nixlore.dev>
In-Reply-To: <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
References: <83780@nixpkgs.nixlore.dev> <83780.patch.2bd6f0744fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83780#discussion_r479939011
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/robustirc-bridge.nix b/nixos/tests/robustirc-bridge.nix
> @@ -0,0 +1,29 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +
> +{
> +  name = "robustirc-bridge";
> +  mate = with pkgs.stdenv.lib.maintainers; {

meta?
