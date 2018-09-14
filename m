From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 14 Sep 2018 23:44:04 +0000
Message-ID: <46679.c421511540@nixpkgs.nixlore.dev>
In-Reply-To: <46679@nixpkgs.nixlore.dev>
References: <46679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46679#issuecomment-421511540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46679&attempt_id=10020f0f-686f-4a5d-8212-5a4643254931)

Attempted: dotnetPackages.Paket, dotnetPackages.FSharpAutoComplete, gdata-sharp

Partial log (click to expand)
```
src/unittests/picasa/TagAccessorTest.cs(12,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
src/unittests/picasa/GPhotoMaxPhotosPerAlbumTest.cs(14,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
src/unittests/picasa/PicasaQueryTest.cs(33,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
src/unittests/picasa/GPhotoBytesUsedTest.cs(14,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
src/unittests/picasa/GPhotoExtensionsTest.cs(14,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
src/unittests/picasa/PicasaFeedTest.cs(15,6): error CS0619: `NUnit.Framework.TestFixtureAttribute' is obsolete: `The NUnit framework shipped with Mono is deprecated and will be removed in a future release. It was based on NUnit 2.4 which is long outdated. Please move to the NUnit NuGet package or some other form of acquiring NUnit.'
Compilation failed: 181 error(s), 12 warnings
make: *** [Makefile:122: tests] Error 1
builder for '/nix/store/0lxqgq2n0dzvwpr347jvibycj9c8zcjx-gdata-sharp-2.2.0.0.drv' failed with exit code 2
error: build of '/nix/store/0lxqgq2n0dzvwpr347jvibycj9c8zcjx-gdata-sharp-2.2.0.0.drv', '/nix/store/dmdlpc8s2cjs9r26n9346v5cngwmdb8c-Paket-1.18.2.drv', '/nix/store/xggs5l71a39dyxllr7yr6i5a5yfr2zp8-FSharp.AutoComplete-0.18.2.drv' failed
```
