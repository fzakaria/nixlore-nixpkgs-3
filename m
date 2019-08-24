From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: init at 2018-05-27
Date: Sat, 24 Aug 2019 14:15:29 +0000
Message-ID: <67380.rc317358979@nixpkgs.nixlore.dev>
In-Reply-To: <67380.rc317355220@nixpkgs.nixlore.dev>
References: <67380@nixpkgs.nixlore.dev> <67380.rc317355220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67380#discussion_r317358979
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uq/default.nix b/pkgs/misc/uq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "uq";
> +  version = "2018-05-27";

I've had a chat in the past with the developer, he's not putting any more effort to this program but I think it's still usable / useful.
