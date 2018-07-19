From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 19:33:56 +0000
Message-ID: <43825.c406389483@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406389483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=55a5ab4f-4db3-4b24-86ef-05b2aa819f91)

Attempted: haskell.packages.ghc821Binary.aeson

Partial log (click to expand)
```
[14 of 24] Compiling Data.Aeson.Internal.Time ( Data/Aeson/Internal/Time.hs, dist/build/Data/Aeson/Internal/Time.o )
[15 of 24] Compiling Data.Aeson.Encoding.Builder ( Data/Aeson/Encoding/Builder.hs, dist/build/Data/Aeson/Encoding/Builder.o )
[16 of 24] Compiling Data.Aeson.Encoding.Internal ( Data/Aeson/Encoding/Internal.hs, dist/build/Data/Aeson/Encoding/Internal.o )
[17 of 24] Compiling Data.Aeson.Encoding ( Data/Aeson/Encoding.hs, dist/build/Data/Aeson/Encoding.o )
[18 of 24] Compiling Data.Aeson.Types.ToJSON ( Data/Aeson/Types/ToJSON.hs, dist/build/Data/Aeson/Types/ToJSON.o )

<no location info>: error:
    <command line>: can't load .so/.DLL for: libHSprimitive-0.6.3.0-9BHPmR1c3jBGsNX8V107zp.so (libHSprimitive-0.6.3.0-9BHPmR1c3jBGsNX8V107zp.so: cannot open shared object file: No such file or directory)
builder for '/nix/store/hzb8vsgif9znrbivk20layd442cffhqh-aeson-1.3.1.1.drv' failed with exit code 1
error: build of '/nix/store/hzb8vsgif9znrbivk20layd442cffhqh-aeson-1.3.1.1.drv' failed
```
