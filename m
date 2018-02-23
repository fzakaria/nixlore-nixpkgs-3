From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.4 -> 2.2.5
Date: Fri, 23 Feb 2018 12:36:49 +0000
Message-ID: <35386.c367998039@nixpkgs.nixlore.dev>
In-Reply-To: <35386@nixpkgs.nixlore.dev>
References: <35386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35386#issuecomment-367998039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35386&attempt_id=569e323b-c847-4679-a1e2-6ed2b69486ca)

Partial log (click to expand)
```
                 from ../../WebCore/html/HTMLElement.h:26,
                 from ../../WebCore/generated/JSHTMLElement.h:24,
                 from ../../WebCore/generated/JSHTMLAppletElement.h:24,
                 from ../../WebCore/generated/JSHTMLAppletElement.cpp:22:
../../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of '/nix/store/d4xgdpfyq5zc5k2bhjwirr9535pffyr3-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/brcw9rfq4s92jaxr0llrp5cq46ffpsq5-poppler-qt4-0.61.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/brcw9rfq4s92jaxr0llrp5cq46ffpsq5-poppler-qt4-0.61.1.drv' failed
```
