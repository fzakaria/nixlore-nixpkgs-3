From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Csu: fix build with CoreFoundation
Date: Wed, 22 Nov 2017 07:58:33 +0000
Message-ID: <31917.r78358134@nixpkgs.nixlore.dev>
In-Reply-To: <31917@nixpkgs.nixlore.dev>
References: <31917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31917#pullrequestreview-78358134
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/lib/libssl.1.0.0.dylib
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/lib/libz.1.2.11.dylib
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/lib/clang/4.0.1/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/lib/clang/4.0.1/lib/darwin/libclang_rt.stats_osx_dynamic.dylib
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/lib/clang/4.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
Adding rpath to /nix/store/paapvpzgkf7snqkw7d2n3gnd7z1603a2-stdenv-bootstrap-tools/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
215041 blocks
```
