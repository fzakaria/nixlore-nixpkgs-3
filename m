From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: package binary tools
Date: Wed, 18 Apr 2018 16:33:47 +0000
Message-ID: <38998.rc182491486@nixpkgs.nixlore.dev>
In-Reply-To: <38998.rc181694269@nixpkgs.nixlore.dev>
References: <38998@nixpkgs.nixlore.dev> <38998.rc181694269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38998#discussion_r182491486
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv
> +{ stdenv, lib

@yegortimoshenko  I always write `lib` as a formal argument in my expressions; have we made a formal decision somewhere to prefer `stdenv.lib` over a separate `lib` argument?
