From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Wed, 22 May 2019 12:53:03 +0000
Message-ID: <58834.rc286472976@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r286472976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,42 @@
> [...]
> +    "-DWITH_JEMALLOC=0"
> +    "-DWITH_JNI=0"
> +    "-DWITH_TESTS=0"
> +    "-DWITH_TOOLS=0"
> +    "-DWITH_BZ2=1"
> +    "-DWITH_LZ4=1"
> +    "-DWITH_SNAPPY=1"
> +    "-DWITH_ZLIB=0"

why was this not enabled?
