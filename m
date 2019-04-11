From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Thu, 11 Apr 2019 10:26:44 +0000
Message-ID: <59252.rc274358012@nixpkgs.nixlore.dev>
In-Reply-To: <59252.patch.ae22f7d35c49@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev> <59252.patch.ae22f7d35c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#discussion_r274358012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/cocoapods/default.nix b/pkgs/development/mobile/cocoapods/default.nix
> @@ -1,9 +1,13 @@
> -{ lib, bundlerEnv, ruby }:
> +{ lib, bundlerApp, ruby,
> +  beta ? false }:

Commas at the start of line, please.
