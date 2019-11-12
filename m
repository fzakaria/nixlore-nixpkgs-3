From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Tue, 12 Nov 2019 06:24:40 +0000
Message-ID: <72366.rc345033459@nixpkgs.nixlore.dev>
In-Reply-To: <72366.patch.d9f72c0305f3@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.patch.d9f72c0305f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r345033459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/clang/msvc-lld.patch b/pkgs/development/compilers/llvm/8/clang/msvc-lld.patch
> @@ -0,0 +1,89 @@
> [...]
> +    for mixing software designed with MinGW in mind with "real" windows
> +    software that needs a MSVC C++ ABI, C++ threads, etc.
> +
> +    Testing in conjunction with https://github.com/NixOS/nixpkgs/pull/72366,
> +    which might be the first fully automated way to cross compile to
> +    Windows.  I haven't taught Nixpkgs to wrap clang-cl like it wraps clang,
> +    so even for some packages that have separate MSVC and MinGW builds
> +    systems (e.g. zlib, opensll), I seem to be having better luck with the

```suggestion
    systems (e.g. zlib, openssl), I seem to be having better luck with the
```
