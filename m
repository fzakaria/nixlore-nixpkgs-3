From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 27 Jun 2017 15:15:15 +0000
Message-ID: <25980.rc124305089@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.728bb987ec4c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.728bb987ec4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124305089
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/corundum/default.nix b/pkgs/development/tools/corundum/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, rubyTool }:
> +
> +rubyTool {
> +  name = "corundum-0.6.2";

is it possible to just set the `pname` and have the version derived from the gemset.nix?
