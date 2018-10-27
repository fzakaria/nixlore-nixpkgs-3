From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: 2.1.402 -> 2.1.403
Date: Sat, 27 Oct 2018 12:13:16 +0000
Message-ID: <48879.c433615247@nixpkgs.nixlore.dev>
In-Reply-To: <48879@nixpkgs.nixlore.dev>
References: <48879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48879#issuecomment-433615247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48879&attempt_id=ab2a66f6-db35-4ac9-943a-e02a1260c908)

Attempted: dotnet-sdk

Partial log (click to expand)
```
no configure script, doing nothing
building
dotnet-sdk version: 2.1.403
installing
post-installation fixup
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hb71m1z9728472mfpq2fx65rfvzb42s-dotnet-sdk-2.1.403/bin
patching script interpreter paths in /nix/store/0hb71m1z9728472mfpq2fx65rfvzb42s-dotnet-sdk-2.1.403
/nix/store/0hb71m1z9728472mfpq2fx65rfvzb42s-dotnet-sdk-2.1.403/sdk/2.1.403/FSharp/RunFsc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0hb71m1z9728472mfpq2fx65rfvzb42s-dotnet-sdk-2.1.403...
```
