From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: don't depend on libunwind
Date: Thu, 03 Oct 2019 23:34:17 +0000
Message-ID: <70321.r297204661@nixpkgs.nixlore.dev>
In-Reply-To: <70321@nixpkgs.nixlore.dev>
References: <70321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70321#pullrequestreview-297204661
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
executables still seem to work across most of the packages 

```
[26 built (1 failed), 83 copied (1550.3 MiB), 492.3 MiB DL]
error: build of '/nix/store/8373j21hf419f6xbjwyxb0v73yhzk9ji-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70321
6 package are marked as broken and were skipped:
clang-sierraHack clang-sierraHack-stdenv darwin.binutils darwin.binutils-unwrapped darwin.cctools darwin.maloader

1 package failed to build:
irods-icommands

16 package were build:
cquery discord discord-canary discord-ptb gitter irods jucipp libcxx libcxxStdenv libcxxabi llvmPackages.libcxxClang python27Packages.pybindgen python27Packages.pygccxml python37Packages.pygccxml sbt-with-scala-native teamspeak_client
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
