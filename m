From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.15.0.1 -> 0.15.2
Date: Sat, 29 Sep 2018 18:20:50 +0000
Message-ID: <47528.c425665598@nixpkgs.nixlore.dev>
In-Reply-To: <47528@nixpkgs.nixlore.dev>
References: <47528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47528#issuecomment-425665598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47528&attempt_id=63be1076-78ff-42a0-94ca-cda035da6aae)

Attempted: bitcoin

Partial log (click to expand)
```
../JavaScriptCore/wtf/StringHasher.h: In static member function 'static unsigned int WTF::StringHasher::hashMemory(const void*)':
../JavaScriptCore/wtf/Assertions.h:326:47: warning: typedef 'dummylength_must_be_a_multible_of_four' locally defined but not used [-Wunused-local-typedefs]
 #define COMPILE_ASSERT(exp, name) typedef int dummy##name [(exp) ? 1 : -1]
                                               ^
../JavaScriptCore/wtf/StringHasher.h:140:9: note: in expansion of macro 'COMPILE_ASSERT'
         COMPILE_ASSERT(!(length % 4), length_must_be_a_multible_of_four);
         ^~~~~~~~~~~~~~
building of '/nix/store/fv1r25n6m2b45cywr148migsmr8cqifc-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cc733nvqwzyjsskn81m8x2qrf5dxiryq-bitcoin-0.15.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cc733nvqwzyjsskn81m8x2qrf5dxiryq-bitcoin-0.15.2.drv' failed
```
