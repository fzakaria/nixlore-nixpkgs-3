From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sat, 17 Aug 2019 00:00:18 +0000
Message-ID: <66730.c522184774@nixpkgs.nixlore.dev>
In-Reply-To: <66730@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#issuecomment-522184774
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm fails to build on macos 10.13

```
error occurred: Command "/nix/store/wmb4c95cyqryqs6adv9hw8gdbnbcffgj-clang-wrapper-7.1.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/private/tmp/nix-build-starship-0.10.1.drv-0/source/target/x86_64-apple-darwin/release/build/libgit2-sys-e37308ba0464081a/out/include" "-I" "libgit2/src" "-I" "libgit2/deps/http-parser" "-I" "libgit2/deps/pcre" "-I" "/private/tmp/nix-build-starship-0.10.1.drv-0/source/target/x86_64-apple-darwin/release/build/libssh2-sys-8abdf09389b53244/out/include" "-I" "/private/tmp/nix-build-starship-0.10.1.drv-0/source/target/x86_64-apple-darwin/release/build/libz-sys-df19de8444dce4eb/out/include" "-fvisibility=hidden" "-DGIT_REGEX_BUILTIN=1" "-DHAVE_STDINT_H=1" "-DHAVE_MEMMOVE=1" "-DNO_RECURSE=1" "-DNEWLINE=10" "-DPOSIX_MALLOC_THRESHOLD=10" "-DLINK_SIZE=2" "-DPARENS_NEST_LIMIT=250" "-DMATCH_LIMIT=10000000" "-DMATCH_LIMIT_RECURSION=MATCH_LIMIT" "-DMAX_NAME_SIZE=32" "-DMAX_NAME_COUNT=10000" "-DSHA1DC_NO_STANDARD_INCLUDES=1" "-DSHA1DC_CUSTOM_INCLUDE_SHA1_C=\"common.h\"" "-DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=\"common.h\"" "-o" "/private/tmp/nix-build-starship-0.10.1.drv-0/source/target/x86_64-apple-darwin/release/build/libgit2-sys-e37308ba0464081a/out/build/libgit2/src/commit_list.o" "-c" "libgit2/src/commit_list.c" with args "cc" did not execute successfully (status code exit code: 1).
```

Looking closer...
