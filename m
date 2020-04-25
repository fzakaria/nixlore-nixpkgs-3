From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplz: 1.8.0 -> 1.9.2
Date: Sat, 25 Apr 2020 20:03:38 +0000
Message-ID: <85988.rc415133593@nixpkgs.nixlore.dev>
In-Reply-To: <85988.rc415128019@nixpkgs.nixlore.dev>
References: <85988@nixpkgs.nixlore.dev> <85988.rc415128019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85988#discussion_r415133593
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httplz/default.nix b/pkgs/tools/networking/httplz/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoBuildFlags = [ "--bin httplz" ];
>    cargoPatches = [ ./cargo-lock.patch ];

I know but at least one of the devs is a heretic. :disappointed:  https://github.com/thecoshman/http/issues/84

> Moreover, it'd let the nixpkgs-update bot generate and send PRs to do this automatically.

I know :cry: 

I'm sure there's a lot of other nice packages with the same features. Maybe we should just drop this package and move on.
