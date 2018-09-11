From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 18:59:29 +0000
Message-ID: <46534.rc216784036@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216782924@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216782924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216784036
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/0001-Fix-build-on-case-insensative-filesystems.patch b/pkgs/development/libraries/glibc/0001-Fix-build-on-case-insensative-filesystems.patch
> @@ -0,0 +1,1542 @@
> [...]
> +-  $(objpfx)test-float-libmvec-alias-avx512-mod.os \
> ++  $(objpfx)test-float-libmvec-alias-avx512-mod.o_shared \
> +   $(objpfx)../mathvec/libmvec_nonshared.a $(libmvec)
> +
> + $(objpfx)test-double-libmvec-sincos-avx512: \
> +--
> +2.18.0
> +

Yeah I am upstreaming that now before merging.
