From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: init at 0.2.51
Date: Tue, 03 Sep 2019 21:01:26 +0000
Message-ID: <67722.rc320476615@nixpkgs.nixlore.dev>
In-Reply-To: <67722.rc320385248@nixpkgs.nixlore.dev>
References: <67722@nixpkgs.nixlore.dev> <67722.rc320385248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67722#discussion_r320476615
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-bindgen-cli/0001-Add-cargo.lock-for-rustPlatform.buildRustPackage-in-.patch b/pkgs/development/tools/wasm-bindgen-cli/0001-Add-cargo.lock-for-rustPlatform.buildRustPackage-in-.patch
> @@ -0,0 +1,2254 @@
> +From ab4953af561946fbbe3a7d6ce0c41931dcb28d4e Mon Sep 17 00:00:00 2001
> +From: Maximilian Bosch <maximilian@mbosch.me>
> +Date: Thu, 29 Aug 2019 21:23:14 +0200
> +Subject: [PATCH] Add cargo.lock for `rustPlatform.buildRustPackage` in nixpkgs

Understood exactly. This won't block merge, but can you submit a PR to them commiting the lock file? Kinda weird they don't have one in their github repo.
