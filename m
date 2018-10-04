From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.15 -> 3.3.16
Date: Thu, 04 Oct 2018 07:15:22 +0000
Message-ID: <47848.c426910486@nixpkgs.nixlore.dev>
In-Reply-To: <47848@nixpkgs.nixlore.dev>
References: <47848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47848#issuecomment-426910486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47848&attempt_id=f337f675-34ba-4603-9b40-e16e16d5232a)

Attempted: arangodb

Partial log (click to expand)
```
       return Shape::SeededHashForObject(key, GetHeap()->HashSeed(), object);
                                                       ^~
In file included from ../../../../3rdParty/V8/v5.7.492.77/./src/code-events.h:11:0,
                 from ../../../../3rdParty/V8/v5.7.492.77/./src/profiler/profiler-listener.h:10,
                 from ../../../../3rdParty/V8/v5.7.492.77/src/profiler/profiler-listener.cc:5:
../../../../3rdParty/V8/v5.7.492.77/./src/globals.h:441:7: note: forward declaration of 'class v8::internal::Heap'
 class Heap;
       ^~~~
building of '/nix/store/lrs2s5qq5jyl16iw4xdkglan5psa4d48-arangodb-3.3.16.drv' timed out after 3600 seconds
error: build of '/nix/store/lrs2s5qq5jyl16iw4xdkglan5psa4d48-arangodb-3.3.16.drv' failed
```
