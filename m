From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add protobuf 3.1.0
Date: Fri, 11 Nov 2016 12:44:15 +0000
Message-ID: <20291.rc87582676@nixpkgs.nixlore.dev>
In-Reply-To: <20291.patch.2350c543f612@nixpkgs.nixlore.dev>
References: <20291@nixpkgs.nixlore.dev> <20291.patch.2350c543f612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20291#discussion_r87582676
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, version, src

Could it take `version` and `sha256` instead of full `src`? (That would simplify calls to the function.)
