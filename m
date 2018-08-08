From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 22:27:17 +0000
Message-ID: <44727.c411573386@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411573386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=a7c81cb9-2e2b-4dcd-a4b9-e9c4a6d60d00)

Attempted: meo

Partial log (click to expand)
```
                 from ../../WebCore/bindings/js/JSDOMGlobalObject.h:30,
                 from ../../WebCore/bindings/js/JSDOMBinding.h:25,
                 from ../../WebCore/generated/JSArrayBufferView.h:24,
                 from ../../WebCore/generated/JSArrayBufferView.cpp:22:
../../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of '/nix/store/2456al5x9kxk6n11a8f6xzgkm0cg2wnf-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/1agmq55ycvf6g4hawvnf5hgaqd068y7d-meo-20121113.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1agmq55ycvf6g4hawvnf5hgaqd068y7d-meo-20121113.drv' failed
```
