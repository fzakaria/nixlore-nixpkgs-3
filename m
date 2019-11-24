From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add lib output
Date: Sun, 24 Nov 2019 19:22:32 +0000
Message-ID: <73803.r321979932@nixpkgs.nixlore.dev>
In-Reply-To: <73803@nixpkgs.nixlore.dev>
References: <73803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73803#pullrequestreview-321979932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS

```
[310 built, 249 copied (114.3 MiB), 14.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73803
1 package are marked as broken and were skipped:
way-cooler

18 package were built:
buildRustCrateTests.allocNoStdLibTest buildRustCrateTests.brotliDecompressorTest buildRustCrateTests.brotliTest buildRustCrateTests.crateBinNoPath1 buildRustCrateTests.crateBinNoPath2 buildRustCrateTests.crateBinNoPath3 buildRustCrateTests.crateBinNoPath4 buildRustCrateTests.crateBinRename1 buildRustCrateTests.crateBinRename2 buildRustCrateTests.crateBinWithPath buildRustCrateTests.customLibName buildRustCrateTests.customLibNameAndLibPath buildRustCrateTests.libPath buildRustCrateTests.srcLib cargo-download cargo-update carnix toml2nix
```

would like for someone to do some more in-depth testing

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
