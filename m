From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 02:49:17 +0000
Message-ID: <21268.rc96106937@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101297@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96106937
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -1,10 +1,10 @@
>  { lib
> -, system, platform, crossSystem, config
> +, localSystem, crossSystem, config

I'll expand https://github.com/NixOS/nixpkgs/pull/21268/files#diff-69df24a05ec3d577cb638113e9837ae1R86. The searching ones can go in https://github.com/NixOS/nixpkgs/pull/21268/files#diff-017a38a631b06991d33857f7681874b3R83.

Oh, and the manual should duplicate this more or less.
