From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Thu, 04 Oct 2018 01:41:45 +0000
Message-ID: <47832.rc222516838@nixpkgs.nixlore.dev>
In-Reply-To: <47832.patch.39422260530d@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev> <47832.patch.39422260530d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#discussion_r222516838
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,16 +1,19 @@
> -{ stdenv, symlinkJoin, fetchurl, boost, brotli, cmake, flatbuffers, gtest, gflags, lz4, python, rapidjson, snappy, zlib, zstd }:
> +{ stdenv, fetchpatch, symlinkJoin, fetchurl, boost, brotli, cmake, flatbuffers, gtest, gflags, lz4, python, rapidjson, snappy, zlib, zstd }:

It looks like the patch is inlined and not actually retrieved via `fetchpatch`; leftover from development?
