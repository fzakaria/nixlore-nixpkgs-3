From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Tue, 20 Mar 2018 15:28:54 +0000
Message-ID: <37196.rc175810972@nixpkgs.nixlore.dev>
In-Reply-To: <37196.patch.cdf612bc0d86@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev> <37196.patch.cdf612bc0d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#discussion_r175810972
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, symlinkJoin, fetchurl, boost, brotli, cmake, flatbuffers, gtest, gflags, lz4, python, pythonPackages, rapidjson, snappy, zlib, zstd }:

either python or pythonPackages
