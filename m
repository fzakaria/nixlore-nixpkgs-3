From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.4 -> 2.2.5
Date: Fri, 23 Feb 2018 11:44:54 +0000
Message-ID: <35386.c367987851@nixpkgs.nixlore.dev>
In-Reply-To: <35386@nixpkgs.nixlore.dev>
References: <35386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35386#issuecomment-367987851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35386&attempt_id=8f2a1685-c38b-439e-82c2-5b3b0910ba2d)

Partial log (click to expand)
```
                 from rendering/RenderObject.h:30,
                 from rendering/RenderText.h:26,
                 from rendering/svg/RenderSVGInlineText.h:26,
                 from rendering/svg/RenderSVGInlineText.cpp:27:
../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of ‘/nix/store/3gvsy6m9ksf4xnkibmh7ds02bj6b32hi-qt-4.8.7.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/7l49yvlyrdw8vax4hg1dw978zm1afj00-poppler-qt4-0.61.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7l49yvlyrdw8vax4hg1dw978zm1afj00-poppler-qt4-0.61.1.drv’ failed
```
