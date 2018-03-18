From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Sun, 18 Mar 2018 20:45:59 +0000
Message-ID: <36834.c374044978@nixpkgs.nixlore.dev>
In-Reply-To: <36834@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#issuecomment-374044978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36834&attempt_id=dd2128df-9bc7-4fb5-9804-1b94ae9c35d5)

Attempted: qtkeychain

Partial log (click to expand)
```
                 from ../../WebCore/generated/JSElement.h:24,
                 from ../../WebCore/generated/JSSVGElement.h:26,
                 from ../../WebCore/generated/JSSVGFEFloodElement.h:26,
                 from ../../WebCore/generated/JSSVGFEFloodElement.cpp:25:
../../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of '/nix/store/wqr0rl0k4bf3vllwbka26bqzc7yq7aaj-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/z12dvm6ymxy7vw6yv78gdwcx6cbisfvp-qtkeychain-qt4-0.8.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z12dvm6ymxy7vw6yv78gdwcx6cbisfvp-qtkeychain-qt4-0.8.0.drv' failed
```
