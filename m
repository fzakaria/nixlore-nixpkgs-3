From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 13 Jun 2017 20:58:28 +0000
Message-ID: <25980.rc121795069@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.70e7e543c549@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.70e7e543c549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r121795069
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/tool/default.nix b/pkgs/development/ruby-modules/tool/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv }@defs:

Is this file supposed to be in the top-level? I don't see any references to it yet.
