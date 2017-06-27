From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 27 Jun 2017 15:15:38 +0000
Message-ID: <25980.rc124305208@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.70e7e543c549@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.70e7e543c549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124305208
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6161,6 +6161,7 @@ with pkgs;
>    bundix = callPackage ../development/ruby-modules/bundix { };
>    bundler = callPackage ../development/ruby-modules/bundler { };
>    bundlerEnv = callPackage ../development/ruby-modules/bundler-env { };
> +  rubyTool = callPackage ../development/ruby-modules/tool { };

maybe call it "bundlerApp" to keep the existing pattern?
